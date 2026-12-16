import Foundation
import Testing
@testable import PiSwiftAI

// Adapted from upstream 03808d77c (v1.10.0), which adds GPT-6.3 Astra: supports-xhigh.test.ts and max-thinking.test.ts.

// OpenAI and Codex reject reasoning.effort "none" for GPT-6.3 Astra, so `off` is unavailable.
@Test(arguments: [
    ("openai", [ModelThinkingLevel.low, .medium, .high, .xhigh, .max]),
    ("azure", [ModelThinkingLevel.low, .medium, .high, .xhigh, .max]),
    ("openai-codex", [ModelThinkingLevel.minimal, .low, .medium, .high, .xhigh, .max]),
])
func catalogV1100Gpt63AstraHasNoOff(_ provider: String, _ levels: [ModelThinkingLevel]) throws {
    let model = try #require(getModel(provider: provider, modelId: "gpt-6.3-astra"))
    #expect(getSupportedThinkingLevels(model) == levels)
    let map = try #require(model.thinkingLevelMap)
    #expect(map.keys.contains(.off))
    #expect(map[.off] == .some(nil))
}

@Test(arguments: [("openai", 272_000), ("openai-codex", 272_000)])
func catalogV1100Gpt63AstraHasOfficialMetadata(_ provider: String, _ contextWindow: Int) throws {
    let model = try #require(getModel(provider: provider, modelId: "gpt-6.3-astra"))
    #expect(model.name == "GPT-6.3 Astra")
    #expect(model.reasoning)
    #expect(model.cost.input == 8)
    #expect(model.cost.output == 40)
    #expect(model.cost.cacheRead == 0.4)
    #expect(model.cost.cacheWrite == 10)
    #expect(model.contextWindow == contextWindow)
}

@Test(arguments: ["openai", "cloudflare-ai-gateway"])
func catalogV1100Gpt63AstraHasLongContextTier(_ provider: String) throws {
    let model = try #require(getModel(provider: provider, modelId: "gpt-6.3-astra"))
    let tier = try #require(model.cost.tiers?.first)
    #expect(tier.inputTokensAbove == 272_000)
    #expect(tier.input == 16)
    #expect(tier.output == 60)
    #expect(tier.cacheRead == 0.8)
    #expect(tier.cacheWrite == 20)
}

@Test func catalogV1100GoogleAIUltraIsLeftOut() {
    #expect(KnownProvider(rawValue: "google-ai-ultra") == nil)
    #expect(getModel(provider: "google-ai-ultra", modelId: "gemini-4-hydrogen") == nil)
}
