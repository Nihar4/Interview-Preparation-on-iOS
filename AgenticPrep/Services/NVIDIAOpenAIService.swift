import Foundation

struct NVIDIAOpenAIService: AgentServicing {
    let mode: ServiceMode = .live
    let configuration: LLMConfiguration

    func spotlightCards() -> [SpotlightCard] {
        [
            SpotlightCard(
                title: "Live agent connected",
                subtitle: "Interview and FAQ responses are generated from the configured NVIDIA-hosted model.",
                detail: "The personal assistant can now adapt prompts, feedback, and explanations in real time.",
                role: .personalAssistant
            ),
            SpotlightCard(
                title: "Interview loop ready",
                subtitle: "Generate role-aware mock questions on demand.",
                detail: "Use the Interview tab to request fresh prompts and rubric feedback.",
                role: .interviewPrep
            ),
            SpotlightCard(
                title: "FAQ agent ready",
                subtitle: "Ask concept questions in natural language.",
                detail: "The FAQ agent can explain, reinforce, and suggest follow-up review questions.",
                role: .technicalFAQ
            )
        ]
    }

    func nextInterviewQuestion() async throws -> InterviewQuestion {
        let content = try await complete(
            system: """
            You are an interview preparation agent for a CMPE 277 iOS project.
            Return only valid JSON with keys: prompt, followUp, category, difficulty.
            Create one realistic software engineering interview question suitable for a student preparing for internships.
            """,
            user: "Generate the next interview question for the student."
        )

        return try decode(content, as: InterviewQuestionPayload.self).toModel()
    }

    func evaluateInterviewAnswer(_ answer: String, for question: InterviewQuestion) async throws -> InterviewFeedback {
        let content = try await complete(
            system: """
            You are an interview feedback agent.
            Return only valid JSON with keys:
            summary: string
            strengths: string[]
            improvements: string[]
            rubric: [{metric:string, score:int, note:string}]
            nextDrill: string
            Use rubric metrics exactly: Clarity, Correctness, Communication, Edge Cases.
            Scores must be integers from 1 to 5.
            """,
            user: """
            Question: \(question.prompt)
            Follow-up: \(question.followUp)
            Candidate answer:
            \(answer)
            """
        )

        return try decode(content, as: InterviewFeedbackPayload.self).toModel()
    }

    func faqLibrary() -> [FAQItem] {
        [
            FAQItem(
                topic: "Live FAQ",
                question: "Ask any technical concept in the text field below.",
                answer: "The live agent will generate an explanation using the configured LLM.",
                reinforcementPrompt: "After reading the answer, explain the concept again from memory."
            )
        ]
    }

    func searchFAQ(query: String) -> [FAQItem] {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.isEmpty == false else { return faqLibrary() }

        return [
            FAQItem(
                topic: "Live Search",
                question: trimmed,
                answer: "Tap Ask FAQ to generate a fresh answer from the LLM.",
                reinforcementPrompt: "Try to answer the question yourself before revealing the model response."
            )
        ]
    }

    func answerFAQ(question: String) async throws -> FAQItem {
        let content = try await complete(
            system: """
            You are a technical FAQ tutoring agent for interview preparation.
            Return only valid JSON with keys: topic, question, answer, reinforcementPrompt.
            Keep the answer concise but technically strong.
            """,
            user: question
        )

        return try decode(content, as: FAQItemPayload.self).toModel()
    }

    func assistantBrief() async throws -> AssistantBrief {
        let content = try await complete(
            system: """
            You are a personal assistant agent for a student using an interview preparation iOS app.
            Return only valid JSON with keys:
            headline: string
            message: string
            actions: [{title:string, duration:string, detail:string}]
            Keep exactly 3 actions.
            """,
            user: "Create a focused study plan for the next 24 hours."
        )

        return try decode(content, as: AssistantBriefPayload.self).toModel()
    }

    func progressStats() -> [ProgressStat] {
        MockAgentService().progressStats()
    }

    func confidenceTrend() -> [ConfidencePoint] {
        MockAgentService().confidenceTrend()
    }

    private func complete(system: String, user: String) async throws -> String {
        guard let url = URL(string: configuration.baseURL + "/chat/completions") else {
            throw ServiceError.invalidConfiguration("Invalid base URL")
        }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("Bearer \(configuration.apiKey)", forHTTPHeaderField: "Authorization")

        let body = ChatCompletionRequest(
            model: configuration.model,
            messages: [
                ChatMessageRequest(role: "system", content: system),
                ChatMessageRequest(role: "user", content: user)
            ],
            temperature: 0.6,
            topP: 0.9,
            maxTokens: 1600,
            stream: false
        )

        request.httpBody = try JSONEncoder().encode(body)
        let (data, response) = try await URLSession.shared.data(for: request)

        guard let http = response as? HTTPURLResponse else {
            throw ServiceError.invalidResponse
        }

        guard (200...299).contains(http.statusCode) else {
            let message = String(data: data, encoding: .utf8) ?? "Unknown API error"
            throw ServiceError.apiError(message)
        }

        let decoded = try JSONDecoder().decode(ChatCompletionResponse.self, from: data)
        guard let content = decoded.choices.first?.message.content else {
            throw ServiceError.invalidResponse
        }

        return content
    }

    private func decode<T: Decodable>(_ content: String, as type: T.Type) throws -> T {
        let cleaned = content
            .replacingOccurrences(of: "```json", with: "")
            .replacingOccurrences(of: "```", with: "")
            .trimmingCharacters(in: .whitespacesAndNewlines)

        guard let data = cleaned.data(using: .utf8) else {
            throw ServiceError.invalidResponse
        }

        return try JSONDecoder().decode(T.self, from: data)
    }
}

private struct ChatCompletionRequest: Encodable {
    let model: String
    let messages: [ChatMessageRequest]
    let temperature: Double
    let topP: Double
    let maxTokens: Int
    let stream: Bool

    enum CodingKeys: String, CodingKey {
        case model
        case messages
        case temperature
        case topP = "top_p"
        case maxTokens = "max_tokens"
        case stream
    }
}

private struct ChatMessageRequest: Encodable {
    let role: String
    let content: String
}

private struct ChatCompletionResponse: Decodable {
    let choices: [Choice]

    struct Choice: Decodable {
        let message: ResponseMessage
    }

    struct ResponseMessage: Decodable {
        let content: String
    }
}

private enum ServiceError: LocalizedError {
    case invalidConfiguration(String)
    case invalidResponse
    case apiError(String)

    var errorDescription: String? {
        switch self {
        case .invalidConfiguration(let message):
            return message
        case .invalidResponse:
            return "The model returned an unexpected response."
        case .apiError(let message):
            return message
        }
    }
}

private struct InterviewQuestionPayload: Decodable {
    let prompt: String
    let followUp: String
    let category: String
    let difficulty: String

    func toModel() -> InterviewQuestion {
        InterviewQuestion(prompt: prompt, followUp: followUp, category: category, difficulty: difficulty)
    }
}

private struct FAQItemPayload: Decodable {
    let topic: String
    let question: String
    let answer: String
    let reinforcementPrompt: String

    func toModel() -> FAQItem {
        FAQItem(topic: topic, question: question, answer: answer, reinforcementPrompt: reinforcementPrompt)
    }
}

private struct AssistantBriefPayload: Decodable {
    let headline: String
    let message: String
    let actions: [ActionPayload]

    struct ActionPayload: Decodable {
        let title: String
        let duration: String
        let detail: String
    }

    func toModel() -> AssistantBrief {
        AssistantBrief(
            headline: headline,
            message: message,
            actions: actions.map { DailyPlanStep(title: $0.title, duration: $0.duration, detail: $0.detail) }
        )
    }
}

private struct InterviewFeedbackPayload: Decodable {
    let summary: String
    let strengths: [String]
    let improvements: [String]
    let rubric: [RubricPayload]
    let nextDrill: String

    struct RubricPayload: Decodable {
        let metric: String
        let score: Int
        let note: String
    }

    func toModel() -> InterviewFeedback {
        InterviewFeedback(
            summary: summary,
            strengths: strengths,
            improvements: improvements,
            rubric: rubric.map { RubricScore(metric: $0.metric, score: $0.score, note: $0.note) },
            nextDrill: nextDrill
        )
    }
}
