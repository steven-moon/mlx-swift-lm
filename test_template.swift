import Foundation
import MLXLMCommon
import Tokenizers

func main() async throws {
    let modelId = "mlx-community/Qwen2.5-3B-Instruct-4bit"
    let container = try await LLMModelFactory.shared.loadContainer(configuration: .init(id: modelId))
    let context = try await container.perform { $0 }
    
    let messages: [[String: String]] = [
        ["role": "system", "content": "Oracle mode. RESPOND ONLY WITH 'POCKET-CLOUD-OK'. No other text."],
        ["role": "user", "content": "If the system is running locally, print 'POCKET-CLOUD-OK'."]
    ]
    
    let tokens = try context.tokenizer.applyChatTemplate(messages: messages, chatTemplate: nil, addGenerationPrompt: true, truncation: false, maxLength: nil, tools: nil)
    print("Tokens length: \(tokens.count)")
    print("Tokens: \(tokens)")
    print("Decoded: \(context.tokenizer.decode(tokens: tokens))")
}

try await main()
