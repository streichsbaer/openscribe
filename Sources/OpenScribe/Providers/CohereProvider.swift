import CoreML
import FluidAudio
import Foundation

enum CohereModelKind: String, CaseIterable, Sendable {
    case transcribe2 = "cohere-transcribe-2"
    case transcribe2Nano = "cohere-transcribe-2-nano"

    var asrModel: CohereAsrConfig.Model {
        switch self {
        case .transcribe2: return .transcribe2
        case .transcribe2Nano: return .transcribe2Nano
        }
    }
}

actor CohereEngine {
    struct Configuration: Equatable, Sendable {
        let model: CohereModelKind
        let directory: URL
        let usesVocabulary: Bool
    }

    private struct Loaded: Sendable {
        let pipeline: CoherePipeline
        let models: CoherePipeline.LoadedModels
    }

    // A recording can finish during warm-up. Both callers await the same load.
    private var loading: (configuration: Configuration, task: Task<Loaded, Error>)?
    private let vocabulary = LocalVocabulary()

    func prepare(configuration: Configuration, boost: LocalVocabulary.Configuration?) async throws {
        _ = try await load(configuration)
        guard loading?.configuration == configuration else { return }
        try await vocabulary.prepare(boost)
    }

    func unload() async {
        loading = nil
        await vocabulary.unload()
    }

    func transcribe(
        audioFileURL: URL,
        configuration: Configuration,
        boost: LocalVocabulary.Configuration?,
        language: String?
    ) async throws -> ParakeetVocabularyBooster.Rescore {
        let hint = try Self.languageHint(for: language)
        let loaded = try await load(configuration)
        let samples = try AudioConverter().resampleAudioFile(audioFileURL)
        let result = try await loaded.pipeline.transcribeLong(
            audio: samples,
            models: loaded.models,
            language: hint,
            transcriptMode: .verbatim,
            skipSilentWindows: true
        )
        guard result.cappedWindows == 0 else {
            throw ProviderError.unsupported("Cohere reached its word limit. Retry with Parakeet or a shorter recording.")
        }
        return try await vocabulary.rescore(
            result.text, timings: result.tokenTimings, samples: samples, configuration: boost
        )
    }

    static let languageCodes = CohereAsrConfig.Language.allCases.map(\.rawValue)

    static func languageHint(for language: String?) throws -> CohereAsrConfig.Language? {
        guard let code = language?.lowercased(), code != "auto" else { return nil }
        guard let hint = CohereAsrConfig.Language(rawValue: code) else {
            throw ProviderError.unsupported("Cohere does not support \(code). Select Auto or another language in Transcribe.")
        }
        return hint
    }

    private func load(_ configuration: Configuration) async throws -> Loaded {
        if let loading, loading.configuration == configuration {
            return try await loading.task.value
        }
        let task = Task {
            let directory = configuration.directory
            let models = try await CoherePipeline.loadModels(
                encoderDir: directory, decoderDir: directory, vocabDir: directory,
                model: configuration.model.asrModel, computeUnits: .cpuAndGPU,
                wordTimestamps: configuration.usesVocabulary
            )
            let pipeline = CoherePipeline()
            // Run an actual window so Core ML prepares the kernels before dictation.
            _ = try await pipeline.transcribe(
                audio: [Float](repeating: 0, count: CohereAsrConfig.sampleRate),
                models: models, language: nil
            )
            return Loaded(pipeline: pipeline, models: models)
        }
        loading = (configuration, task)
        do {
            return try await task.value
        } catch {
            if loading?.task == task { loading = nil }
            throw error
        }
    }
}

struct CohereProvider: TranscriptionProvider {
    let id = "cohere_transcribe"
    let displayName = "Local Cohere"
    let engine: CohereEngine
    let configuration: CohereEngine.Configuration
    let boost: LocalVocabulary.Configuration?

    init(engine: CohereEngine, modelManager: ModelDownloadManager, model: String, vocabulary: [VocabularyEntry]) throws {
        guard let kind = CohereModelKind(rawValue: model), modelManager.isInstalled(modelID: model) else {
            throw ProviderError.missingModel(model)
        }
        self.engine = engine
        configuration = .init(
            model: kind, directory: modelManager.localPath(for: model), usesVocabulary: !vocabulary.isEmpty
        )
        boost = LocalVocabulary.Configuration(entries: vocabulary, modelManager: modelManager)
    }

    func transcribe(audioFileURL: URL, language: String?, model: String, instruction: String?) async throws -> TranscriptResult {
        guard model == configuration.model.rawValue else { throw ProviderError.missingModel(model) }
        let start = Date()
        let result = try await engine.transcribe(
            audioFileURL: audioFileURL, configuration: configuration, boost: boost, language: language
        )
        let text = result.text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty else {
            throw ProviderError.processFailed("Cohere detected no speech. Check your microphone or retry with another model.")
        }
        return TranscriptResult(
            text: text, providerId: id, model: model, latencyMs: Int(Date().timeIntervalSince(start) * 1_000),
            inputTokens: nil, outputTokens: nil, vocabularyFixes: result.fixes
        )
    }
}
