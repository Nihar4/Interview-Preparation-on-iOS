import Foundation

@MainActor
final class AppViewModel: ObservableObject {
    @Published var spotlightCards: [SpotlightCard] = []
    @Published var currentQuestion: InterviewQuestion
    @Published var answerDraft = ""
    @Published var feedback: InterviewFeedback?
    @Published var faqQuery = ""
    @Published var faqItems: [FAQItem] = []
    @Published var assistantBrief: AssistantBrief
    @Published var progressStats: [ProgressStat] = []
    @Published var confidenceTrend: [ConfidencePoint] = []
    @Published var chatMessages: [ChatMessage] = []
    @Published var faqAnswer: FAQItem?
    @Published var isWorking = false
    @Published var errorMessage: String?
    @Published var configuration = LLMConfiguration()
    @Published var serviceMode: ServiceMode = .mock

    private let configurationDefaults = UserDefaults.standard

    private enum Keys {
        static let apiKey = "llm.apiKey"
        static let baseURL = "llm.baseURL"
        static let model = "llm.model"
    }

    init(service: AgentServicing = MockAgentService()) {
        self.currentQuestion = InterviewQuestion(
            prompt: "Loading your next interview question...",
            followUp: "The configured agent will provide a follow-up prompt.",
            category: "Preparation",
            difficulty: "Startup"
        )
        self.assistantBrief = AssistantBrief(
            headline: "Preparing your assistant brief...",
            message: "The app will load either demo data or live LLM guidance depending on your configuration.",
            actions: []
        )
        loadConfiguration()
        reload()
        seedMessages()
        Task {
            await refreshLiveContent()
        }
    }

    func reload() {
        let service = currentService()
        serviceMode = service.mode
        spotlightCards = service.spotlightCards()
        faqItems = service.faqLibrary()
        progressStats = service.progressStats()
        confidenceTrend = service.confidenceTrend()
    }

    func submitAnswer() async {
        let trimmed = answerDraft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.isEmpty == false else { return }

        isWorking = true
        errorMessage = nil
        chatMessages.append(ChatMessage(role: .interviewPrep, isUser: true, text: trimmed, timestamp: .now))
        do {
            let result = try await currentService().evaluateInterviewAnswer(trimmed, for: currentQuestion)
            feedback = result
            chatMessages.append(ChatMessage(role: .personalAssistant, isUser: false, text: result.summary, timestamp: .now))
        } catch {
            errorMessage = error.localizedDescription
        }
        isWorking = false
    }

    func loadNextQuestion() async {
        isWorking = true
        errorMessage = nil
        do {
            currentQuestion = try await currentService().nextInterviewQuestion()
        } catch {
            errorMessage = error.localizedDescription
        }
        answerDraft = ""
        feedback = nil
        isWorking = false
    }

    func searchFAQ() {
        faqItems = currentService().searchFAQ(query: faqQuery)
    }

    func askFAQ() async {
        let trimmed = faqQuery.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.isEmpty == false else { return }

        isWorking = true
        errorMessage = nil
        do {
            faqAnswer = try await currentService().answerFAQ(question: trimmed)
        } catch {
            errorMessage = error.localizedDescription
        }
        isWorking = false
    }

    func saveConfiguration() async {
        configurationDefaults.set(configuration.apiKey, forKey: Keys.apiKey)
        configurationDefaults.set(configuration.baseURL, forKey: Keys.baseURL)
        configurationDefaults.set(configuration.model, forKey: Keys.model)
        reload()
        await refreshLiveContent()
    }

    func clearConfiguration() {
        configuration = LLMConfiguration()
        configurationDefaults.removeObject(forKey: Keys.apiKey)
        configurationDefaults.removeObject(forKey: Keys.baseURL)
        configurationDefaults.removeObject(forKey: Keys.model)
        faqAnswer = nil
        reload()
        Task {
            await refreshLiveContent()
        }
    }

    func refreshLiveContent() async {
        reload()
        answerDraft = ""
        feedback = nil
        faqAnswer = nil
        isWorking = true
        errorMessage = nil
        do {
            currentQuestion = try await currentService().nextInterviewQuestion()
            assistantBrief = try await currentService().assistantBrief()
        } catch {
            assistantBrief = AssistantBrief(
                headline: "Using demo assistant brief.",
                message: "The live model could not be reached, so the app stayed usable in demo mode. Check the API key, base URL, or model name in Settings.",
                actions: MockAgentService().assistantBriefActionsFallback()
            )
            errorMessage = error.localizedDescription
            currentQuestion = try! await MockAgentService().nextInterviewQuestion()
        }
        serviceMode = currentService().mode
        isWorking = false
    }

    private func seedMessages() {
        chatMessages = [
            ChatMessage(
                role: .personalAssistant,
                isUser: false,
                text: "Welcome back. I merged your mock feedback with your FAQ weak spots and built a short study loop for today.",
                timestamp: .now
            ),
            ChatMessage(
                role: .technicalFAQ,
                isUser: false,
                text: "Quick refresh: quicksort partition locks the pivot into its final sorted position.",
                timestamp: .now
            )
        ]
    }

    private func loadConfiguration() {
        let env = ProcessInfo.processInfo.environment
        let storedAPIKey = configurationDefaults.string(forKey: Keys.apiKey) ?? ""
        let storedBaseURL = configurationDefaults.string(forKey: Keys.baseURL) ?? ""
        let storedModel = configurationDefaults.string(forKey: Keys.model) ?? ""

        configuration = LLMConfiguration(
            apiKey: storedAPIKey.isEmpty ? (env["NVIDIA_API_KEY"] ?? "") : storedAPIKey,
            baseURL: storedBaseURL.isEmpty ? (env["NVIDIA_BASE_URL"] ?? "https://integrate.api.nvidia.com/v1") : storedBaseURL,
            model: storedModel.isEmpty ? (env["NVIDIA_MODEL"] ?? "moonshotai/kimi-k2-instruct-0905") : storedModel
        )
    }

    private func currentService() -> AgentServicing {
        if configuration.isConfigured {
            return NVIDIAOpenAIService(configuration: configuration)
        }
        return MockAgentService()
    }
}
