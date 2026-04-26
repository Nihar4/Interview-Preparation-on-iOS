import Foundation
import SwiftUI

struct MockAgentService: AgentServicing {
    let mode: ServiceMode = .mock

    private let faqItems: [FAQItem] = [
        FAQItem(
            topic: "Algorithms",
            question: "What invariant should I remember during quicksort partitioning?",
            answer: "After partition completes, all values on the left are less than or equal to the pivot, all values on the right are greater than or equal to it, and the pivot is fixed in its final sorted position.",
            reinforcementPrompt: "Explain why the pivot never needs to be revisited after partition."
        ),
        FAQItem(
            topic: "iOS",
            question: "What is the difference between @StateObject and @ObservedObject?",
            answer: "@StateObject owns the lifecycle of an observable object inside a view, while @ObservedObject watches an object owned elsewhere. Use @StateObject at the creation boundary.",
            reinforcementPrompt: "Describe a bug you could introduce by creating a view model with @ObservedObject inside a parent view."
        ),
        FAQItem(
            topic: "System Design",
            question: "Why do interviewers care about trade-offs more than the final architecture diagram?",
            answer: "Trade-offs show how you reason under constraints. Interviewers want to hear what you optimize for, what you intentionally leave out, and how the design changes when requirements change.",
            reinforcementPrompt: "Give two situations where you would favor availability over consistency."
        ),
        FAQItem(
            topic: "Behavioral",
            question: "How should I structure a STAR answer without sounding rehearsed?",
            answer: "Lead with the situation and task quickly, spend most of your time on actions you personally took, and end with a measurable result plus a reflection about what changed afterward.",
            reinforcementPrompt: "Turn a weak teamwork example into a stronger STAR story with a concrete result."
        )
    ]

    func spotlightCards() -> [SpotlightCard] {
        [
            SpotlightCard(
                title: "Tonight's strongest move",
                subtitle: "Run a backend mock focused on API design trade-offs.",
                detail: "Your last two sessions were solid on correctness but light on communication framing.",
                role: .interviewPrep
            ),
            SpotlightCard(
                title: "Concept slipping",
                subtitle: "Refresh partition invariants before tomorrow's drill.",
                detail: "The FAQ agent flagged repeated hesitation on algorithm proof language.",
                role: .technicalFAQ
            ),
            SpotlightCard(
                title: "Pocket assistant brief",
                subtitle: "Two focused tasks. Fifteen minutes total.",
                detail: "The unified agent is nudging a quick review now so tomorrow's mock starts warm.",
                role: .personalAssistant
            )
        ]
    }

    func nextInterviewQuestion() async throws -> InterviewQuestion {
        InterviewQuestion(
            prompt: "Design a notification system for an interview prep app that nudges users with the right flashcard or mock reminder at the right time.",
            followUp: "How would you prevent over-notifying users while still keeping engagement high?",
            category: "System Design",
            difficulty: "Mid-Level"
        )
    }

    func evaluateInterviewAnswer(_ answer: String, for question: InterviewQuestion) async throws -> InterviewFeedback {
        let lowercased = answer.lowercased()
        let mentionedPersonalization = lowercased.contains("personal") || lowercased.contains("segment")
        let mentionedRateLimit = lowercased.contains("rate") || lowercased.contains("throttle") || lowercased.contains("frequency")
        let mentionedMetrics = lowercased.contains("metric") || lowercased.contains("ctr") || lowercased.contains("retention")
        let lengthScore = min(max(answer.count / 38, 2), 5)

        let clarity = min(lengthScore + (mentionedMetrics ? 1 : 0), 5)
        let correctness = min(3 + (mentionedPersonalization ? 1 : 0) + (mentionedRateLimit ? 1 : 0), 5)
        let communication = min(2 + (answer.contains("\n") ? 2 : 1), 5)
        let edgeCases = min(2 + (mentionedRateLimit ? 2 : 0), 5)

        return InterviewFeedback(
            summary: "You’re framing the product goal well. The next lift is naming the delivery logic, user safeguards, and success metrics more explicitly.",
            strengths: [
                "You kept the design tied to the user journey instead of listing random infrastructure.",
                mentionedPersonalization ? "You mentioned personalization, which matches the agentic goal of the assignment." : "Your answer stays understandable even without deep jargon."
            ],
            improvements: [
                mentionedRateLimit ? "Push the trade-off further by explaining how you would tune notification caps per user segment." : "Call out frequency caps, quiet hours, and opt-in preferences so the design feels production aware.",
                mentionedMetrics ? "Add one failure mode and one recovery plan to round out the answer." : "Mention metrics like open rate, mock completion, or flashcard recovery to show how you would measure quality."
            ],
            rubric: [
                RubricScore(metric: "Clarity", score: clarity, note: "Structure is easy to follow."),
                RubricScore(metric: "Correctness", score: correctness, note: "Core system pieces are present."),
                RubricScore(metric: "Communication", score: communication, note: "A stronger opening and recap would land even better."),
                RubricScore(metric: "Edge Cases", score: edgeCases, note: "User fatigue and delivery safeguards matter here.")
            ],
            nextDrill: question.followUp
        )
    }

    func faqLibrary() -> [FAQItem] {
        faqItems
    }

    func searchFAQ(query: String) -> [FAQItem] {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.isEmpty == false else { return faqItems }

        return faqItems.filter {
            $0.topic.localizedCaseInsensitiveContains(trimmed) ||
            $0.question.localizedCaseInsensitiveContains(trimmed) ||
            $0.answer.localizedCaseInsensitiveContains(trimmed)
        }
    }

    func answerFAQ(question: String) async throws -> FAQItem {
        let match = searchFAQ(query: question).first
        return match ?? FAQItem(
            topic: "Custom",
            question: question,
            answer: "This is a demo fallback answer. Connect the live LLM from the Settings tab to get dynamic technical explanations.",
            reinforcementPrompt: "Rephrase the concept in your own words and connect it to an interview scenario."
        )
    }

    func assistantBrief() async throws -> AssistantBrief {
        AssistantBrief(
            headline: "Your assistant has a plan for the next 24 hours.",
            message: "Based on your recent mock feedback and FAQ misses, focus on one design explanation, one algorithm refresh, and a short reflection so tomorrow's practice starts sharper.",
            actions: assistantBriefActionsFallback()
        )
    }

    func progressStats() -> [ProgressStat] {
        [
            ProgressStat(label: "Mocks This Week", value: "3x", footnote: "Up from 0 last week", color: Color(red: 0.13, green: 0.46, blue: 0.90)),
            ProgressStat(label: "Topic Recovery", value: "48h", footnote: "From confused to confident", color: Color(red: 0.11, green: 0.68, blue: 0.56)),
            ProgressStat(label: "Open Tabs", value: "0", footnote: "Everything lives in the app", color: Color(red: 0.98, green: 0.61, blue: 0.19))
        ]
    }

    func confidenceTrend() -> [ConfidencePoint] {
        [
            ConfidencePoint(week: "W1", score: 22),
            ConfidencePoint(week: "W2", score: 38),
            ConfidencePoint(week: "W3", score: 46),
            ConfidencePoint(week: "W4", score: 61),
            ConfidencePoint(week: "W5", score: 73),
            ConfidencePoint(week: "W6", score: 86),
            ConfidencePoint(week: "Offer", score: 98)
        ]
    }

    func assistantBriefActionsFallback() -> [DailyPlanStep] {
        [
            DailyPlanStep(title: "Mock warm-up", duration: "6 min", detail: "Answer one design prompt out loud and include metrics plus trade-offs."),
            DailyPlanStep(title: "FAQ recovery", duration: "4 min", detail: "Review quicksort invariants and restate them without notes."),
            DailyPlanStep(title: "Reflection", duration: "3 min", detail: "Write one sentence about what you usually forget under pressure.")
        ]
    }
}
