import XCTest
@testable import OpenScribe

final class CohereProviderTests: XCTestCase {
    func testLanguageHints() throws {
        let modes = ProviderModelCatalog.languageModes(for: "cohere_transcribe")
        XCTAssertEqual(modes.count, 15)
        XCTAssertEqual(modes.first, "auto")
        XCTAssertTrue(modes.contains("ja"))
        XCTAssertFalse(ProviderModelCatalog.languageModes(for: "parakeet").contains("ja"))
        XCTAssertNil(try CohereEngine.languageHint(for: nil))
        XCTAssertNil(try CohereEngine.languageHint(for: "auto"))
        XCTAssertEqual(try CohereEngine.languageHint(for: "DE"), .german)
        XCTAssertEqual(try CohereEngine.languageHint(for: "ja"), .japanese)
        XCTAssertThrowsError(try CohereEngine.languageHint(for: "sv"))
    }

    func testCohereIsLocalAndOptional() {
        let provider = "cohere_transcribe"
        XCTAssertTrue(ProviderModelCatalog.isLocalTranscriptionProvider(provider))
        XCTAssertEqual(
            ProviderModelCatalog.fallbackModels(for: provider, usage: .transcription),
            ["cohere-transcribe-2", "cohere-transcribe-2-nano"]
        )
        for model in CohereModelKind.allCases {
            XCTAssertEqual(SetupAssistantChecklist.localOption(for: model.rawValue).providerID, provider)
        }
        XCTAssertEqual(SetupAssistantChecklist.defaultLocalModelID, "parakeet-ultra")
    }
}
