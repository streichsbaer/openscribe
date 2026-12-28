import FluidAudio
import Foundation

/// Parakeet and Cohere both supply token timings for the same audio-based spelling corrections.
actor LocalVocabulary {
    struct Configuration: Equatable, Sendable {
        let entries: [VocabularyEntry]
        let modelDirectory: URL

        init?(entries: [VocabularyEntry], modelManager: ModelDownloadManager) {
            let modelID = ModelDownloadManager.parakeetVocabularyModelID
            guard !entries.isEmpty, modelManager.isInstalled(modelID: modelID) else { return nil }
            self.entries = entries
            modelDirectory = modelManager.localPath(for: modelID)
        }
    }

    private var loaded: (configuration: Configuration, booster: ParakeetVocabularyBooster)?

    func prepare(_ configuration: Configuration?) async throws {
        guard let configuration else { return unload() }
        _ = try await load(configuration)
    }

    func unload() {
        loaded = nil
    }

    func rescore(
        _ text: String, timings: [TokenTiming]?, samples: [Float], configuration: Configuration?
    ) async throws -> ParakeetVocabularyBooster.Rescore {
        guard let configuration, let timings else { return .init(text: text, fixes: []) }
        return try await load(configuration).rescore(text: text, tokenTimings: timings, samples: samples)
    }

    private func load(_ configuration: Configuration) async throws -> ParakeetVocabularyBooster {
        if let loaded, loaded.configuration == configuration { return loaded.booster }
        let booster = try await ParakeetVocabularyBooster(
            entries: configuration.entries, modelDirectory: configuration.modelDirectory
        )
        loaded = (configuration, booster)
        return booster
    }
}
