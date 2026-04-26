import Foundation
import SwiftUI

enum ServiceMode: String {
    case mock = "Demo Mode"
    case live = "Live LLM"
}

enum AgentRole: String, CaseIterable, Identifiable {
    case interviewPrep = "Interview Prep"
    case technicalFAQ = "Technical FAQ"
    case personalAssistant = "Personal Assistant"

    var id: String { rawValue }

    var symbol: String {
        switch self {
        case .interviewPrep:
            return "person.crop.rectangle.stack"
        case .technicalFAQ:
            return "text.book.closed"
        case .personalAssistant:
            return "sparkles.rectangle.stack"
        }
    }

    var tint: Color {
        switch self {
        case .interviewPrep:
            return Color(red: 0.13, green: 0.46, blue: 0.90)
        case .technicalFAQ:
            return Color(red: 0.11, green: 0.68, blue: 0.56)
        case .personalAssistant:
            return Color(red: 0.98, green: 0.61, blue: 0.19)
        }
    }
}

struct SpotlightCard: Identifiable {
    let id = UUID()
    let title: String
    let subtitle: String
    let detail: String
    let role: AgentRole
}

struct InterviewQuestion: Identifiable {
    let id = UUID()
    let prompt: String
    let followUp: String
    let category: String
    let difficulty: String
}

struct RubricScore: Identifiable {
    let id = UUID()
    let metric: String
    let score: Int
    let note: String
}

struct InterviewFeedback {
    let summary: String
    let strengths: [String]
    let improvements: [String]
    let rubric: [RubricScore]
    let nextDrill: String
}

struct FAQItem: Identifiable {
    let id = UUID()
    let topic: String
    let question: String
    let answer: String
    let reinforcementPrompt: String
}

struct ProgressStat: Identifiable {
    let id = UUID()
    let label: String
    let value: String
    let footnote: String
    let color: Color
}

struct ConfidencePoint: Identifiable {
    let id = UUID()
    let week: String
    let score: Double
}

struct DailyPlanStep: Identifiable {
    let id = UUID()
    let title: String
    let duration: String
    let detail: String
}

struct AssistantBrief {
    let headline: String
    let message: String
    let actions: [DailyPlanStep]
}

struct ChatMessage: Identifiable {
    let id = UUID()
    let role: AgentRole
    let isUser: Bool
    let text: String
    let timestamp: Date
}

struct LLMConfiguration {
    var apiKey: String = ""
    var baseURL: String = "https://integrate.api.nvidia.com/v1"
    var model: String = "moonshotai/kimi-k2-instruct-0905"

    var isConfigured: Bool {
        apiKey.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty == false
    }
}
