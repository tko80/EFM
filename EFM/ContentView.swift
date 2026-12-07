import SwiftUI
import AVFoundation
import UniformTypeIdentifiers
import UIKit
import Combine

// MARK: - Local Progress Store
@MainActor
final class EFMStore: ObservableObject {
    @Published var completedLessons: Set<String> = [] { didSet { save() } }
    @Published var bookmarkedWords: Set<String> = [] { didSet { save() } }
    @Published var quizBest = 0 { didSet { save() } }
    @Published var quizAttempts = 0 { didSet { save() } }
    @Published var studyDays: Set<String> = [] { didSet { save() } }
    @Published var selectedTrack: String = "All" { didSet { UserDefaults.standard.set(selectedTrack, forKey: "efm.selected.track") } }
    @Published var showMyanmar: Bool = true { didSet { UserDefaults.standard.set(showMyanmar, forKey: "efm.show.myanmar") } }

    private let key = "efm.local.progress.v2"

    private struct Snapshot: Codable {
        var completedLessons: [String]
        var bookmarkedWords: [String]
        var quizBest: Int
        var quizAttempts: Int
        var studyDays: [String]
    }

    init() {
        self.selectedTrack = UserDefaults.standard.string(forKey: "efm.selected.track") ?? "All"
        if UserDefaults.standard.object(forKey: "efm.show.myanmar") != nil {
            self.showMyanmar = UserDefaults.standard.bool(forKey: "efm.show.myanmar")
        }
        load()
    }

    func markStudied() {
        studyDays.insert(Self.dayKey(Date()))
    }

    func toggleBookmark(_ word: String) {
        if bookmarkedWords.contains(word) {
            bookmarkedWords.remove(word)
        } else {
            bookmarkedWords.insert(word)
        }
    }

    func finishLesson(_ id: String) {
        completedLessons.insert(id)
        markStudied()
    }

    func recordQuiz(_ score: Int) {
        quizAttempts += 1
        quizBest = max(quizBest, score)
        markStudied()
    }

    var currentCEFRLevel: String {
        let levels = ["A1", "A2", "B1", "B2", "C1", "C2"]
        for lvl in levels {
            let lvlLessons = EFMContent.lessons.filter { $0.level == lvl }
            if !lvlLessons.allSatisfy({ completedLessons.contains($0.id) }) {
                return lvl
            }
        }
        return "C2"
    }

    var nextRecommendedLesson: EFMLesson {
        EFMContent.lessons.first(where: { !completedLessons.contains($0.id) }) ?? EFMContent.lessons[0]
    }

    func exportURL() throws -> URL {
        let snapshot = Snapshot(
            completedLessons: Array(completedLessons),
            bookmarkedWords: Array(bookmarkedWords),
            quizBest: quizBest,
            quizAttempts: quizAttempts,
            studyDays: Array(studyDays)
        )
        let data = try JSONEncoder.pretty.encode(snapshot)
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("EFM-Academy-Backup.json")
        try data.write(to: url, options: .atomic)
        return url
    }

    func restore(data: Data) throws {
        let s = try JSONDecoder().decode(Snapshot.self, from: data)
        completedLessons = Set(s.completedLessons)
        bookmarkedWords = Set(s.bookmarkedWords)
        quizBest = s.quizBest
        quizAttempts = s.quizAttempts
        studyDays = Set(s.studyDays)
    }

    private func save() {
        let s = Snapshot(
            completedLessons: Array(completedLessons),
            bookmarkedWords: Array(bookmarkedWords),
            quizBest: quizBest,
            quizAttempts: quizAttempts,
            studyDays: Array(studyDays)
        )
        if let data = try? JSONEncoder().encode(s) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: key) ?? UserDefaults.standard.data(forKey: "efm.local.progress.v1"),
              let s = try? JSONDecoder().decode(Snapshot.self, from: data) else { return }
        completedLessons = Set(s.completedLessons)
        bookmarkedWords = Set(s.bookmarkedWords)
        quizBest = s.quizBest
        quizAttempts = s.quizAttempts
        studyDays = Set(s.studyDays)
    }

    static func dayKey(_ date: Date) -> String {
        let f = DateFormatter()
        f.dateFormat = "yyyy-MM-dd"
        return f.string(from: date)
    }
}

private extension JSONEncoder {
    static var pretty: JSONEncoder {
        let e = JSONEncoder()
        e.outputFormatting = [.prettyPrinted, .sortedKeys]
        return e
    }
}

// MARK: - Speech Service
@MainActor
final class SpeechService: ObservableObject {
    static let shared = SpeechService()
    private let speaker = AVSpeechSynthesizer()
    @Published var isSpeaking = false

    func speak(_ text: String, rate: Float = AVSpeechUtteranceDefaultSpeechRate) {
        speaker.stopSpeaking(at: .immediate)
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        utterance.rate = rate
        isSpeaking = true
        speaker.speak(utterance)
    }

    func stop() {
        speaker.stopSpeaking(at: .immediate)
        isSpeaking = false
    }
}

// MARK: - Root Content View
struct ContentView: View {
    @EnvironmentObject private var reminderManager: ReminderManager
    @AppStorage("efm.hasSeenWelcome") private var hasSeenWelcome = false
    @StateObject private var store = EFMStore()

    var body: some View {
        Group {
            if !hasSeenWelcome {
                WelcomeView { hasSeenWelcome = true }
            } else {
                TabView {
                    HomeView()
                        .tabItem { Label("Dashboard", systemImage: "square.grid.2x2.fill") }
                    LessonsView()
                        .tabItem { Label("Courses", systemImage: "book.closed.fill") }
                    VocabularyView()
                        .tabItem { Label("Vocab", systemImage: "character.book.closed.fill") }
                    PracticeView()
                        .tabItem { Label("Speaking", systemImage: "waveform") }
                    QuizView()
                        .tabItem { Label("Exam", systemImage: "checklist") }
                    ProgressViewScreen()
                        .tabItem { Label("Progress", systemImage: "chart.bar.fill") }
                    SettingsView()
                        .tabItem { Label("Settings", systemImage: "gearshape.fill") }
                }
                .environmentObject(store)
            }
        }
        .preferredColorScheme(.light)
        .tint(EFMTheme.blue)
        .task {
            if reminderManager.isEnabled {
                await reminderManager.updateReminder(enabled: true)
            }
        }
    }
}

// MARK: - Welcome Onboarding
struct WelcomeView: View {
    let onContinue: () -> Void

    var body: some View {
        ZStack {
            EFMTheme.background.ignoresSafeArea()
            VStack(spacing: 24) {
                Spacer()
                ZStack {
                    RoundedRectangle(cornerRadius: 34)
                        .fill(LinearGradient(colors: [EFMTheme.blue, EFMTheme.deepBlue], startPoint: .topLeading, endPoint: .bottomTrailing))
                        .frame(width: 128, height: 128)
                        .shadow(color: EFMTheme.blue.opacity(0.28), radius: 20, y: 10)
                    Image(systemName: "graduationcap.fill")
                        .font(.system(size: 54))
                        .foregroundStyle(.white)
                }

                VStack(spacing: 10) {
                    Text("EFM ACADEMY")
                        .font(.caption.bold())
                        .tracking(2)
                        .foregroundStyle(EFMTheme.blue)
                    Text("English For Me")
                        .font(.system(size: 36, weight: .black, design: .rounded))
                        .foregroundStyle(EFMTheme.deepBlue)
                    Text("Structured English Course from Basic (A1) to Advanced Mastery (C2) with Bilingual Support.")
                        .font(.subheadline)
                        .foregroundStyle(EFMTheme.muted)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 12)
                }

                VStack(alignment: .leading, spacing: 12) {
                    featureRow(icon: "sparkles", title: "Step-by-Step Modules", subtitle: "Grammar formulas, bilingual explanations & mini-quizzes")
                    featureRow(icon: "speaker.wave.2.fill", title: "Native Audio Pronunciation", subtitle: "Listen & repeat drills for real speaking confidence")
                    featureRow(icon: "icloud.slash.fill", title: "100% Offline Ready", subtitle: "Study anytime without internet connection")
                }
                .padding(18)
                .background(.white, in: RoundedRectangle(cornerRadius: 22))

                Spacer()

                Button(action: onContinue) {
                    HStack {
                        Text("Start Learning Now")
                        Image(systemName: "arrow.right")
                    }
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 17)
                    .background(EFMTheme.blue, in: RoundedRectangle(cornerRadius: 18))
                }
                .padding(.bottom, 16)
            }
            .padding(24)
        }
    }

    private func featureRow(icon: String, title: String, subtitle: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: icon)
                .font(.headline)
                .foregroundStyle(EFMTheme.blue)
                .frame(width: 38, height: 38)
                .background(EFMTheme.paleBlue, in: RoundedRectangle(cornerRadius: 12))
            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.subheadline.bold()).foregroundStyle(EFMTheme.ink)
                Text(subtitle).font(.caption).foregroundStyle(EFMTheme.muted)
            }
            Spacer()
        }
    }
}

// MARK: - Course Dashboard (HomeView)
struct HomeView: View {
    @EnvironmentObject var store: EFMStore

    private var percent: Double {
        EFMContent.lessons.isEmpty ? 0 : Double(store.completedLessons.count) / Double(EFMContent.lessons.count)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Header
                    HStack {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("EFM LEARNING STUDIO")
                                .font(.caption2.bold())
                                .tracking(1.4)
                                .foregroundStyle(EFMTheme.blue)
                            Text("Welcome back, Learner")
                                .font(.title2.bold())
                                .foregroundStyle(EFMTheme.ink)
                        }
                        Spacer()
                        Button {
                            store.showMyanmar.toggle()
                        } label: {
                            Text(store.showMyanmar ? "EN + MM" : "EN Only")
                                .font(.caption.bold())
                                .foregroundStyle(EFMTheme.blue)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 7)
                                .background(EFMTheme.paleBlue, in: Capsule())
                        }
                    }

                    // Hero Course Card
                    VStack(alignment: .leading, spacing: 14) {
                        HStack {
                            Text("CURRENT LEVEL: \(store.currentCEFRLevel)")
                                .font(.caption.bold())
                                .padding(.horizontal, 10)
                                .padding(.vertical, 5)
                                .background(.white.opacity(0.2), in: Capsule())
                                .foregroundStyle(.white)
                            Spacer()
                            Text("\(Int(percent * 100))% Complete")
                                .font(.caption.bold())
                                .foregroundStyle(.white)
                        }

                        Text("Basic to Advanced Roadmap")
                            .font(.title3.bold())
                            .foregroundStyle(.white)

                        Text(store.showMyanmar ? "အခြေခံ A1 မှ အဆင့်မြင့် C2 အထိ စနစ်တကျ လေ့လာပါ" : "Structured CEFR modules with grammar, audio & quizzes")
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.9))

                        ProgressView(value: percent)
                            .tint(.white)

                        HStack {
                            Label("\(store.completedLessons.count)/\(EFMContent.lessons.count) Modules", systemImage: "book.fill")
                            Spacer()
                            Label("\(store.studyDays.count) Study Days", systemImage: "flame.fill")
                        }
                        .font(.caption.bold())
                        .foregroundStyle(.white.opacity(0.95))
                    }
                    .padding(20)
                    .background(
                        LinearGradient(colors: [EFMTheme.blue, EFMTheme.deepBlue], startPoint: .topLeading, endPoint: .bottomTrailing),
                        in: RoundedRectangle(cornerRadius: 24)
                    )
                    .shadow(color: EFMTheme.blue.opacity(0.2), radius: 14, y: 8)

                    // Next Up Action Card
                    VStack(alignment: .leading, spacing: 10) {
                        Text("UP NEXT IN YOUR COURSE")
                            .font(.caption.bold())
                            .foregroundStyle(EFMTheme.muted)

                        NavigationLink {
                            LessonDetailView(lesson: store.nextRecommendedLesson)
                        } label: {
                            HStack(spacing: 14) {
                                Text(store.nextRecommendedLesson.level)
                                    .font(.headline.bold())
                                    .foregroundStyle(.white)
                                    .frame(width: 52, height: 52)
                                    .background(EFMTheme.levelColor(store.nextRecommendedLesson.level), in: RoundedRectangle(cornerRadius: 15))

                                VStack(alignment: .leading, spacing: 4) {
                                    Text("\(store.nextRecommendedLesson.moduleNumber) · \(store.nextRecommendedLesson.track)")
                                        .font(.caption.bold())
                                        .foregroundStyle(EFMTheme.blue)
                                    Text(store.nextRecommendedLesson.title)
                                        .font(.headline)
                                        .foregroundStyle(EFMTheme.ink)
                                    if store.showMyanmar {
                                        Text(store.nextRecommendedLesson.myanmarTitle)
                                            .font(.caption)
                                            .foregroundStyle(EFMTheme.muted)
                                    }
                                }
                                Spacer()
                                Image(systemName: "play.circle.fill")
                                    .font(.title2)
                                    .foregroundStyle(EFMTheme.blue)
                            }
                            .padding(16)
                            .background(.white, in: RoundedRectangle(cornerRadius: 20))
                        }
                    }

                    // 3-Stage Curriculum Overview
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Course Tracks")
                            .font(.title3.bold())
                            .foregroundStyle(EFMTheme.ink)

                        HStack(spacing: 10) {
                            trackSummaryCard(title: "Basic", range: "A1 – A2", levels: ["A1", "A2"])
                            trackSummaryCard(title: "Intermediate", range: "B1 – B2", levels: ["B1", "B2"])
                            trackSummaryCard(title: "Advanced", range: "C1 – C2", levels: ["C1", "C2"])
                        }
                    }

                    // Quick Stats Strip
                    HStack(spacing: 12) {
                        miniStatCard(value: "\(store.bookmarkedWords.count)", label: "Saved Words", icon: "bookmark.fill")
                        miniStatCard(value: "\(store.quizBest)%", label: "Best Exam", icon: "trophy.fill")
                        miniStatCard(value: "15m", label: "Daily Goal", icon: "target")
                    }
                }
                .padding(18)
            }
            .background(EFMTheme.background)
            .navigationTitle("EFM Academy")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    private func trackSummaryCard(title: String, range: String, levels: [String]) -> some View {
        let trackLessons = EFMContent.lessons.filter { levels.contains($0.level) }
        let doneCount = trackLessons.filter { store.completedLessons.contains($0.id) }.count
        return VStack(alignment: .leading, spacing: 6) {
            Text(range)
                .font(.caption2.bold())
                .foregroundStyle(EFMTheme.blue)
            Text(title)
                .font(.subheadline.bold())
                .foregroundStyle(EFMTheme.ink)
            Text("\(doneCount)/\(trackLessons.count) done")
                .font(.caption2)
                .foregroundStyle(EFMTheme.muted)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(.white, in: RoundedRectangle(cornerRadius: 16))
    }

    private func miniStatCard(value: String, label: String, icon: String) -> some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .foregroundStyle(EFMTheme.blue)
            Text(value)
                .font(.headline.bold())
                .foregroundStyle(EFMTheme.ink)
            Text(label)
                .font(.caption2)
                .foregroundStyle(EFMTheme.muted)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(.white, in: RoundedRectangle(cornerRadius: 16))
    }
}

// MARK: - Structured Courses View (Basic to Advanced)
struct LessonsView: View {
    @EnvironmentObject var store: EFMStore
    @State private var selectedFilter = "All"
    private let filters = ["All", "Basic", "Intermediate", "Advanced"]

    private var visibleLevels: [EFMLevelInfo] {
        switch selectedFilter {
        case "Basic":
            return EFMContent.levels.filter { $0.code == "A1" || $0.code == "A2" }
        case "Intermediate":
            return EFMContent.levels.filter { $0.code == "B1" || $0.code == "B2" }
        case "Advanced":
            return EFMContent.levels.filter { $0.code == "C1" || $0.code == "C2" }
        default:
            return EFMContent.levels
        }
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                Picker("Track", selection: $selectedFilter) {
                    ForEach(filters, id: \.self) { track in
                        Text(track).tag(track)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal, 16)
                .padding(.vertical, 10)
                .background(EFMTheme.background)

                List {
                    ForEach(visibleLevels) { lvl in
                        Section {
                            ForEach(EFMContent.lessons.filter { $0.level == lvl.code }) { lesson in
                                NavigationLink {
                                    LessonDetailView(lesson: lesson)
                                } label: {
                                    LessonRow(lesson: lesson, done: store.completedLessons.contains(lesson.id), showMyanmar: store.showMyanmar)
                                }
                            }
                        } header: {
                            VStack(alignment: .leading, spacing: 2) {
                                Text("\(lvl.code) · \(lvl.title) (\(lvl.trackName))")
                                    .font(.subheadline.bold())
                                    .foregroundStyle(EFMTheme.deepBlue)
                                if store.showMyanmar {
                                    Text(lvl.myanmarName)
                                        .font(.caption)
                                        .foregroundStyle(EFMTheme.muted)
                                }
                            }
                            .textCase(nil)
                        }
                    }
                }
                .scrollContentBackground(.hidden)
                .background(EFMTheme.background)
            }
            .navigationTitle("Curriculum (A1–C2)")
        }
    }
}

struct LessonRow: View {
    let lesson: EFMLesson
    let done: Bool
    let showMyanmar: Bool

    var body: some View {
        HStack(spacing: 12) {
            Text(lesson.level)
                .font(.headline.bold())
                .foregroundStyle(.white)
                .frame(width: 46, height: 46)
                .background(EFMTheme.levelColor(lesson.level), in: RoundedRectangle(cornerRadius: 13))

            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 6) {
                    Text(lesson.moduleNumber)
                        .font(.caption2.bold())
                        .foregroundStyle(EFMTheme.blue)
                    Text("· \(lesson.durationMinutes) min")
                        .font(.caption2)
                        .foregroundStyle(EFMTheme.muted)
                }
                Text(lesson.title)
                    .font(.headline)
                    .foregroundStyle(EFMTheme.ink)
                if showMyanmar {
                    Text(lesson.myanmarTitle)
                        .font(.caption)
                        .foregroundStyle(EFMTheme.muted)
                }
            }
            Spacer()
            if done {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(EFMTheme.success)
            } else {
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundStyle(EFMTheme.muted)
            }
        }
        .padding(.vertical, 5)
    }
}

// MARK: - Interactive Lesson Studio
struct LessonDetailView: View {
    let lesson: EFMLesson
    @EnvironmentObject var store: EFMStore
    @State private var selectedTab = 0
    @State private var taskAnswers: [UUID: Int] = [:]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 18) {
                // Top Metadata Pill Bar
                HStack(spacing: 8) {
                    Text("\(lesson.level) · \(lesson.track)")
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(EFMTheme.levelColor(lesson.level), in: Capsule())

                    Text(lesson.moduleNumber)
                        .font(.caption.bold())
                        .foregroundStyle(EFMTheme.blue)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(EFMTheme.paleBlue, in: Capsule())

                    Spacer()

                    Label("\(lesson.durationMinutes)m", systemImage: "clock")
                        .font(.caption.bold())
                        .foregroundStyle(EFMTheme.muted)
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text(lesson.title)
                        .font(.title.bold())
                        .foregroundStyle(EFMTheme.ink)
                    if store.showMyanmar {
                        Text(lesson.myanmarTitle)
                            .font(.subheadline.weight(.medium))
                            .foregroundStyle(EFMTheme.blue)
                    }
                    Text(lesson.description)
                        .font(.subheadline)
                        .foregroundStyle(EFMTheme.muted)
                        .padding(.top, 2)
                }

                // Lesson Section Switcher
                Picker("Lesson Section", selection: $selectedTab) {
                    Text("1. Theory").tag(0)
                    Text("2. Examples & Vocab").tag(1)
                    Text("3. Quick Check").tag(2)
                }
                .pickerStyle(.segmented)

                if selectedTab == 0 {
                    // Grammar Focus & Formulas
                    VStack(alignment: .leading, spacing: 14) {
                        cardSection(title: "Grammar Focus: \(lesson.grammarFocus)", icon: "lightbulb.fill") {
                            Text(lesson.explanation)
                                .font(.body)
                                .foregroundStyle(EFMTheme.ink)
                            if store.showMyanmar {
                                Divider()
                                Text(lesson.myanmarSummary)
                                    .font(.subheadline)
                                    .foregroundStyle(EFMTheme.deepBlue)
                            }
                        }

                        cardSection(title: "Sentence Patterns & Formulas", icon: "function") {
                            VStack(alignment: .leading, spacing: 8) {
                                ForEach(lesson.formulas, id: \.self) { formula in
                                    HStack(spacing: 8) {
                                        Image(systemName: "checkmark.seal.fill")
                                            .font(.caption)
                                            .foregroundStyle(EFMTheme.blue)
                                        Text(formula)
                                            .font(.subheadline.monospaced())
                                            .foregroundStyle(EFMTheme.ink)
                                    }
                                    .padding(10)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .background(EFMTheme.paleBlue.opacity(0.6), in: RoundedRectangle(cornerRadius: 10))
                                }
                            }
                        }
                    }
                } else if selectedTab == 1 {
                    // Audio Examples & Key Vocabulary
                    VStack(alignment: .leading, spacing: 14) {
                        cardSection(title: "Real-Life Examples (Tap to Listen)", icon: "speaker.wave.2.fill") {
                            VStack(alignment: .leading, spacing: 12) {
                                ForEach(lesson.examples, id: \.en) { item in
                                    HStack(alignment: .top, spacing: 10) {
                                        VStack(alignment: .leading, spacing: 4) {
                                            Text(item.en)
                                                .font(.subheadline.weight(.semibold))
                                                .foregroundStyle(EFMTheme.ink)
                                            if store.showMyanmar {
                                                Text(item.mm)
                                                    .font(.caption)
                                                    .foregroundStyle(EFMTheme.muted)
                                            }
                                        }
                                        Spacer()
                                        Button {
                                            SpeechService.shared.speak(item.en)
                                        } label: {
                                            Image(systemName: "speaker.wave.2.circle.fill")
                                                .font(.title2)
                                                .foregroundStyle(EFMTheme.blue)
                                        }
                                    }
                                    if item.en != lesson.examples.last?.en {
                                        Divider()
                                    }
                                }
                            }
                        }

                        cardSection(title: "Key Vocabulary", icon: "text.book.closed.fill") {
                            VStack(alignment: .leading, spacing: 12) {
                                ForEach(lesson.words) { w in
                                    VStack(alignment: .leading, spacing: 4) {
                                        HStack {
                                            Text(w.word)
                                                .font(.headline)
                                                .foregroundStyle(EFMTheme.deepBlue)
                                            Text(w.phonetic)
                                                .font(.caption)
                                                .foregroundStyle(EFMTheme.muted)
                                            Spacer()
                                            Button {
                                                SpeechService.shared.speak(w.word)
                                            } label: {
                                                Image(systemName: "speaker.wave.2.fill")
                                                    .foregroundStyle(EFMTheme.blue)
                                            }
                                            Button {
                                                store.toggleBookmark(w.word)
                                            } label: {
                                                Image(systemName: store.bookmarkedWords.contains(w.word) ? "bookmark.fill" : "bookmark")
                                                    .foregroundStyle(EFMTheme.blue)
                                            }
                                        }
                                        Text(w.meaning)
                                            .font(.subheadline)
                                        if store.showMyanmar {
                                            Text(w.myanmar)
                                                .font(.caption.bold())
                                                .foregroundStyle(EFMTheme.blue)
                                        }
                                        Text("\"\(w.example)\"")
                                            .font(.caption)
                                            .foregroundStyle(EFMTheme.muted)
                                    }
                                    if w.id != lesson.words.last?.id {
                                        Divider()
                                    }
                                }
                            }
                        }
                    }
                } else {
                    // Interactive Mini-Quiz inside Lesson
                    VStack(alignment: .leading, spacing: 14) {
                        ForEach(Array(lesson.miniQuiz.enumerated()), id: \.element.id) { idx, task in
                            cardSection(title: "Exercise \(idx + 1)", icon: "pencil.and.outline") {
                                VStack(alignment: .leading, spacing: 10) {
                                    Text(task.question)
                                        .font(.headline)
                                        .foregroundStyle(EFMTheme.ink)
                                    Text("Hint: \(task.hint)")
                                        .font(.caption)
                                        .foregroundStyle(EFMTheme.muted)

                                    ForEach(task.options.indices, id: \.self) { optIdx in
                                        let chosen = taskAnswers[task.id]
                                        Button {
                                            taskAnswers[task.id] = optIdx
                                        } label: {
                                            HStack {
                                                Text(task.options[optIdx])
                                                    .foregroundStyle(EFMTheme.ink)
                                                Spacer()
                                                if let chosen = chosen {
                                                    if optIdx == task.correctIndex {
                                                        Image(systemName: "checkmark.circle.fill").foregroundStyle(EFMTheme.success)
                                                    } else if chosen == optIdx {
                                                        Image(systemName: "xmark.circle.fill").foregroundStyle(.red)
                                                    }
                                                }
                                            }
                                            .padding(12)
                                            .background(chosen == optIdx ? EFMTheme.paleBlue : EFMTheme.background, in: RoundedRectangle(cornerRadius: 12))
                                        }
                                    }

                                    if taskAnswers[task.id] != nil {
                                        Text(task.explanation)
                                            .font(.caption)
                                            .foregroundStyle(EFMTheme.deepBlue)
                                            .padding(10)
                                            .frame(maxWidth: .infinity, alignment: .leading)
                                            .background(EFMTheme.paleBlue, in: RoundedRectangle(cornerRadius: 10))
                                    }
                                }
                            }
                        }
                    }
                }

                // Complete Module Button
                Button {
                    store.finishLesson(lesson.id)
                } label: {
                    Label(
                        store.completedLessons.contains(lesson.id) ? "Module Completed" : "Complete Module & Save Progress",
                        systemImage: "checkmark.circle.fill"
                    )
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(store.completedLessons.contains(lesson.id) ? EFMTheme.success : EFMTheme.blue, in: RoundedRectangle(cornerRadius: 16))
                }
                .padding(.top, 6)
            }
            .padding(18)
        }
        .background(EFMTheme.background)
        .navigationTitle(lesson.moduleNumber)
        .navigationBarTitleDisplayMode(.inline)
    }

    private func cardSection<Content: View>(title: String, icon: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            Label(title, systemImage: icon)
                .font(.subheadline.bold())
                .foregroundStyle(EFMTheme.deepBlue)
            content()
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.white, in: RoundedRectangle(cornerRadius: 18))
    }
}

// MARK: - Vocabulary Bank
struct VocabularyView: View {
    @EnvironmentObject var store: EFMStore
    @State private var search = ""
    @State private var savedOnly = false
    @State private var levelFilter = "All"
    private let levelOptions = ["All", "A1", "A2", "B1", "B2", "C1", "C2"]

    private var words: [EFMWord] {
        EFMContent.allWords.filter { w in
            let matchesSearch = search.isEmpty ||
                w.word.localizedCaseInsensitiveContains(search) ||
                w.meaning.localizedCaseInsensitiveContains(search) ||
                w.myanmar.localizedCaseInsensitiveContains(search)
            let matchesSaved = !savedOnly || store.bookmarkedWords.contains(w.word)
            let matchesLevel = levelFilter == "All" || w.level == levelFilter
            return matchesSearch && matchesSaved && matchesLevel
        }
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Toggle("Saved words only", isOn: $savedOnly)
                    Picker("CEFR Level", selection: $levelFilter) {
                        ForEach(levelOptions, id: \.self) { lvl in
                            Text(lvl).tag(lvl)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section("Vocabulary Bank · \(words.count) words") {
                    ForEach(words) { word in
                        VStack(alignment: .leading, spacing: 6) {
                            HStack {
                                Text(word.word)
                                    .font(.headline)
                                    .foregroundStyle(EFMTheme.deepBlue)
                                Text(word.phonetic)
                                    .font(.caption)
                                    .foregroundStyle(EFMTheme.muted)
                                Spacer()
                                Button {
                                    SpeechService.shared.speak(word.word)
                                } label: {
                                    Image(systemName: "speaker.wave.2.fill")
                                }
                                Button {
                                    store.toggleBookmark(word.word)
                                } label: {
                                    Image(systemName: store.bookmarkedWords.contains(word.word) ? "bookmark.fill" : "bookmark")
                                        .foregroundStyle(EFMTheme.blue)
                                }
                            }
                            Text(word.meaning)
                                .font(.subheadline)
                            if store.showMyanmar {
                                Text(word.myanmar)
                                    .font(.caption.bold())
                                    .foregroundStyle(EFMTheme.blue)
                            }
                            Text(word.example)
                                .font(.caption)
                                .foregroundStyle(EFMTheme.muted)
                            Text(word.level)
                                .font(.caption2.bold())
                                .padding(.horizontal, 8)
                                .padding(.vertical, 2)
                                .background(EFMTheme.paleBlue, in: Capsule())
                                .foregroundStyle(EFMTheme.blue)
                        }
                        .padding(.vertical, 5)
                    }
                }
            }
            .searchable(text: $search, prompt: "Search English or Myanmar words")
            .scrollContentBackground(.hidden)
            .background(EFMTheme.background)
            .navigationTitle("Vocabulary")
        }
    }
}

// MARK: - Speaking & Listening Studio
struct PracticeView: View {
    @EnvironmentObject var store: EFMStore
    @State private var index = 0
    @State private var slowSpeed = false

    private var currentPhrase: SpeakingPhrase {
        EFMContent.speakingPhrases[index]
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                HStack {
                    Text("\(currentPhrase.level) · \(currentPhrase.category)")
                        .font(.caption.bold())
                        .foregroundStyle(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(EFMTheme.levelColor(currentPhrase.level), in: Capsule())
                    Spacer()
                    Text("Drill \(index + 1) of \(EFMContent.speakingPhrases.count)")
                        .font(.caption.bold())
                        .foregroundStyle(EFMTheme.muted)
                }

                Spacer()

                VStack(spacing: 14) {
                    Text("LISTEN & REPEAT")
                        .font(.caption.bold())
                        .tracking(1.5)
                        .foregroundStyle(EFMTheme.blue)

                    Text(currentPhrase.english)
                        .font(.title2.weight(.bold))
                        .foregroundStyle(EFMTheme.ink)
                        .multilineTextAlignment(.center)

                    if store.showMyanmar {
                        Text(currentPhrase.myanmar)
                            .font(.subheadline)
                            .foregroundStyle(EFMTheme.muted)
                            .multilineTextAlignment(.center)
                    }

                    Divider()

                    Label(currentPhrase.tip, systemImage: "mouth.fill")
                        .font(.caption)
                        .foregroundStyle(EFMTheme.deepBlue)
                }
                .padding(24)
                .frame(maxWidth: .infinity)
                .background(.white, in: RoundedRectangle(cornerRadius: 24))

                HStack(spacing: 12) {
                    Button {
                        SpeechService.shared.speak(currentPhrase.english, rate: slowSpeed ? 0.36 : 0.48)
                        store.markStudied()
                    } label: {
                        Label("Play Audio", systemImage: "speaker.wave.2.fill")
                            .font(.headline)
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(EFMTheme.blue, in: RoundedRectangle(cornerRadius: 16))
                    }

                    Button {
                        slowSpeed.toggle()
                    } label: {
                        Text(slowSpeed ? "0.75x Slow" : "1.0x Normal")
                            .font(.subheadline.bold())
                            .foregroundStyle(EFMTheme.blue)
                            .padding()
                            .background(EFMTheme.paleBlue, in: RoundedRectangle(cornerRadius: 16))
                    }
                }

                HStack {
                    Button {
                        index = (index - 1 + EFMContent.speakingPhrases.count) % EFMContent.speakingPhrases.count
                    } label: {
                        Label("Previous", systemImage: "chevron.left")
                    }
                    .disabled(index == 0)

                    Spacer()

                    Button {
                        index = (index + 1) % EFMContent.speakingPhrases.count
                    } label: {
                        Label("Next Drill", systemImage: "chevron.right")
                    }
                }
                .font(.subheadline.bold())

                Spacer()
            }
            .padding(22)
            .background(EFMTheme.background)
            .navigationTitle("Speaking Studio")
        }
    }
}

// MARK: - Comprehensive Exam (QuizView)
struct QuizView: View {
    @EnvironmentObject var store: EFMStore
    @State private var current = 0
    @State private var selected: Int?
    @State private var score = 0
    @State private var finished = false
    @State private var answered = false

    private var questions: [QuizQuestion] { EFMContent.quizQuestions }

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 18) {
                if finished {
                    Spacer()
                    Image(systemName: "trophy.fill")
                        .font(.system(size: 60))
                        .foregroundStyle(EFMTheme.blue)
                        .frame(maxWidth: .infinity)
                    Text("Assessment Completed!")
                        .font(.title.bold())
                        .frame(maxWidth: .infinity)
                    Text("Score: \(score) / \(questions.count) (\(Int((Double(score)/Double(questions.count)*100).rounded()))%)")
                        .font(.title3.bold())
                        .foregroundStyle(EFMTheme.deepBlue)
                        .frame(maxWidth: .infinity)
                    Text("All-Time Best: \(store.quizBest)%")
                        .foregroundStyle(EFMTheme.muted)
                        .frame(maxWidth: .infinity)
                    Button("Retake Exam") { restart() }
                        .buttonStyle(EFMPrimaryButton())
                    Spacer()
                } else {
                    HStack {
                        Text("Question \(current + 1) of \(questions.count)")
                            .font(.subheadline.bold())
                        Text(questions[current].level)
                            .font(.caption.bold())
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(EFMTheme.paleBlue, in: Capsule())
                            .foregroundStyle(EFMTheme.blue)
                        Spacer()
                        Text("Score: \(score)")
                            .font(.subheadline.bold())
                            .foregroundStyle(EFMTheme.blue)
                    }

                    ProgressView(value: Double(current + 1), total: Double(questions.count))
                        .tint(EFMTheme.blue)

                    Text(questions[current].prompt)
                        .font(.title3.bold())
                        .foregroundStyle(EFMTheme.ink)

                    ForEach(questions[current].choices.indices, id: \.self) { i in
                        Button {
                            choose(i)
                        } label: {
                            HStack {
                                Text(questions[current].choices[i])
                                    .foregroundStyle(EFMTheme.ink)
                                    .multilineTextAlignment(.leading)
                                Spacer()
                                if answered {
                                    if i == questions[current].answer {
                                        Image(systemName: "checkmark.circle.fill")
                                            .foregroundStyle(EFMTheme.success)
                                    } else if selected == i {
                                        Image(systemName: "xmark.circle.fill")
                                            .foregroundStyle(.red)
                                    }
                                }
                            }
                            .padding(15)
                            .background(selected == i ? EFMTheme.paleBlue : .white, in: RoundedRectangle(cornerRadius: 15))
                            .overlay(
                                RoundedRectangle(cornerRadius: 15)
                                    .stroke(selected == i ? EFMTheme.blue : EFMTheme.paleBlue, lineWidth: 1)
                            )
                        }
                        .disabled(answered)
                    }

                    if answered {
                        Text(questions[current].explanation)
                            .font(.subheadline)
                            .foregroundStyle(EFMTheme.deepBlue)
                            .padding(14)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(.white, in: RoundedRectangle(cornerRadius: 14))

                        Button(current == questions.count - 1 ? "See Final Results" : "Next Question") {
                            next()
                        }
                        .buttonStyle(EFMPrimaryButton())
                    }
                    Spacer()
                }
            }
            .padding(20)
            .background(EFMTheme.background)
            .navigationTitle("Placement & Exam")
        }
    }

    private func choose(_ index: Int) {
        guard !answered else { return }
        selected = index
        answered = true
        if index == questions[current].answer {
            score += 1
        }
    }

    private func next() {
        if current == questions.count - 1 {
            finished = true
            store.recordQuiz(Int((Double(score) / Double(questions.count) * 100).rounded()))
        } else {
            current += 1
            selected = nil
            answered = false
        }
    }

    private func restart() {
        current = 0
        score = 0
        selected = nil
        answered = false
        finished = false
    }
}

struct EFMPrimaryButton: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(15)
            .background(EFMTheme.blue.opacity(configuration.isPressed ? 0.8 : 1), in: RoundedRectangle(cornerRadius: 16))
    }
}

// MARK: - Progress Analytics Screen
struct ProgressViewScreen: View {
    @EnvironmentObject var store: EFMStore

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Course Analytics")
                        .font(.title2.bold())
                        .foregroundStyle(EFMTheme.ink)

                    stat("Current CEFR Tier", store.currentCEFRLevel, "graduationcap.fill")
                    stat("Modules Completed", "\(store.completedLessons.count) / \(EFMContent.lessons.count)", "book.fill")
                    stat("Saved Vocabulary", "\(store.bookmarkedWords.count) words", "bookmark.fill")
                    stat("Exam Attempts", "\(store.quizAttempts)", "checklist")
                    stat("Best Exam Score", "\(store.quizBest)%", "trophy.fill")
                    stat("Active Study Days", "\(store.studyDays.count) days", "calendar")

                    VStack(alignment: .leading, spacing: 10) {
                        Text("Mastery Breakdown by Level")
                            .font(.headline)
                            .foregroundStyle(EFMTheme.ink)

                        ForEach(EFMContent.levels) { lvl in
                            let lvlLessons = EFMContent.lessons.filter { $0.level == lvl.code }
                            let completed = lvlLessons.filter { store.completedLessons.contains($0.id) }.count
                            VStack(alignment: .leading, spacing: 4) {
                                HStack {
                                    Text("\(lvl.code) · \(lvl.title)")
                                        .font(.caption.bold())
                                    Spacer()
                                    Text("\(completed)/\(lvlLessons.count)")
                                        .font(.caption)
                                        .foregroundStyle(EFMTheme.muted)
                                }
                                ProgressView(value: Double(completed), total: Double(max(lvlLessons.count, 1)))
                                    .tint(EFMTheme.levelColor(lvl.code))
                            }
                        }
                    }
                    .padding(16)
                    .background(.white, in: RoundedRectangle(cornerRadius: 18))
                }
                .padding(18)
            }
            .background(EFMTheme.background)
            .navigationTitle("My Progress")
        }
    }

    private func stat(_ title: String, _ value: String, _ icon: String) -> some View {
        HStack {
            Image(systemName: icon)
                .foregroundStyle(EFMTheme.blue)
                .frame(width: 42, height: 42)
                .background(EFMTheme.paleBlue, in: RoundedRectangle(cornerRadius: 12))
            Text(title)
                .foregroundStyle(EFMTheme.ink)
            Spacer()
            Text(value)
                .font(.headline)
                .foregroundStyle(EFMTheme.deepBlue)
        }
        .padding(14)
        .background(.white, in: RoundedRectangle(cornerRadius: 17))
    }
}

// MARK: - Settings View
struct SettingsView: View {
    @EnvironmentObject private var store: EFMStore
    @EnvironmentObject private var reminderManager: ReminderManager
    @State private var exportURL: URL?
    @State private var showingExporter = false
    @State private var showingImporter = false
    @State private var statusMessage = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Course Display") {
                    Toggle("Show Myanmar explanations (EN + MM)", isOn: $store.showMyanmar)
                }

                Section("Daily Learning Reminder") {
                    Toggle("Enable reminder", isOn: $reminderManager.isEnabled)
                        .onChange(of: reminderManager.isEnabled) { enabled in
                            Task { await reminderManager.updateReminder(enabled: enabled) }
                        }
                    DatePicker("Reminder time", selection: $reminderManager.reminderTime, displayedComponents: .hourAndMinute)
                        .onChange(of: reminderManager.reminderTime) { _ in
                            Task { await reminderManager.updateReminder(enabled: reminderManager.isEnabled) }
                        }
                    Text("EFM schedules an offline local notification on your iPhone.")
                        .font(.caption)
                        .foregroundStyle(EFMTheme.muted)
                }

                Section("Backup & Restore") {
                    Button {
                        do {
                            exportURL = try store.exportURL()
                            showingExporter = true
                        } catch {
                            statusMessage = "Could not create backup."
                        }
                    } label: {
                        Label("Export progress backup", systemImage: "square.and.arrow.up")
                    }

                    Button {
                        showingImporter = true
                    } label: {
                        Label("Restore from backup", systemImage: "square.and.arrow.down")
                    }

                    if !statusMessage.isEmpty {
                        Text(statusMessage)
                            .font(.caption)
                            .foregroundStyle(EFMTheme.muted)
                    }
                }

                Section("About EFM Academy") {
                    LabeledContent("App", value: "EFM – English For Me")
                    LabeledContent("Curriculum", value: "Basic (A1) – Advanced (C2)")
                    LabeledContent("Version", value: "3.0 (36 Modules)")
                }
            }
            .navigationTitle("Settings")
            .sheet(isPresented: $showingExporter) {
                if let url = exportURL {
                    ShareSheet(url: url)
                }
            }
            .fileImporter(isPresented: $showingImporter, allowedContentTypes: [.json], allowsMultipleSelection: false) { result in
                do {
                    guard let url = try result.get().first else { return }
                    let access = url.startAccessingSecurityScopedResource()
                    defer { if access { url.stopAccessingSecurityScopedResource() } }
                    try store.restore(data: Data(contentsOf: url))
                    statusMessage = "Backup restored successfully."
                } catch {
                    statusMessage = "Restore failed. Please choose a valid EFM backup."
                }
            }
        }
    }
}

struct ShareSheet: UIViewControllerRepresentable {
    let url: URL
    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: [url], applicationActivities: nil)
    }
    func updateUIViewController(_ controller: UIActivityViewController, context: Context) {}
}
