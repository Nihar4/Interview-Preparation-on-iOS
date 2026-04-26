import Foundation

protocol AgentServicing {
    var mode: ServiceMode { get }
    func spotlightCards() -> [SpotlightCard]
    func nextInterviewQuestion() async throws -> InterviewQuestion
    func evaluateInterviewAnswer(_ answer: String, for question: InterviewQuestion) async throws -> InterviewFeedback
    func faqLibrary() -> [FAQItem]
    func searchFAQ(query: String) -> [FAQItem]
    func answerFAQ(question: String) async throws -> FAQItem
    func assistantBrief() async throws -> AssistantBrief
    func progressStats() -> [ProgressStat]
    func confidenceTrend() -> [ConfidencePoint]
}
