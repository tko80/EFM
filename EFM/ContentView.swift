import SwiftUI
import AVFoundation
import UniformTypeIdentifiers
import UIKit
import Combine

// MARK: - Learning content
struct EFMWord: Identifiable, Codable, Hashable {
    var id: String { word }
    let word: String
    let meaning: String
    let example: String
    let level: String
}

struct EFMLesson: Identifiable, Hashable {
    let id: String
    let level: String
    let title: String
    let description: String
    let explanation: String
    let examples: [String]
    let words: [EFMWord]
}

enum EFMContent {
    static let lessons: [EFMLesson] = [
        lesson("A1-1", "A1", "Introducing Yourself", "Say your name and where you are from.", "Use 'I am' or 'I'm' to introduce yourself. Use 'My name is...' to say your name.", ["Hello, my name is Alex.", "I am from Myanmar.", "Nice to meet you."], [("hello","a greeting","Hello! How are you?"),("name","what someone is called","My name is May."),("from","indicating origin","I am from Myanmar.")]),
        lesson("A1-2", "A1", "Everyday Greetings", "Greet people politely.", "Use 'Good morning' in the morning, 'Good afternoon' after midday, and 'Good evening' later in the day.", ["Good morning!", "How are you?", "I'm fine, thank you."], [("morning","the early part of the day","I study in the morning."),("fine","well or okay","I am fine, thanks."),("thank you","a polite expression of thanks","Thank you for your help.")]),
        lesson("A2-1", "A2", "Daily Routines", "Talk about regular activities.", "Use the present simple for habits. Add -s to most verbs after he, she, or it.", ["I start work at seven.", "She studies English every day.", "We usually have lunch at noon."], [("usually","most of the time","I usually walk to work."),("start","to begin","I start at seven."),("everyday","happening each day","I practise every day.")]),
        lesson("A2-2", "A2", "Asking for Directions", "Ask where places are.", "Use 'Where is...?' to ask about a place. 'Turn left' and 'turn right' give directions.", ["Excuse me, where is the station?", "Go straight ahead.", "Turn left at the next street."], [("straight","without turning","Go straight ahead."),("corner","where two streets meet","Turn right at the corner."),("near","not far away","The shop is near here.")]),
        lesson("B1-1", "B1", "Talking About Experience", "Describe things you have done.", "Use the present perfect: have/has + past participle. It connects past experience with now.", ["I have visited Bagan.", "She has worked here for two years.", "Have you ever tried this food?"], [("experience","knowledge gained by doing something","It was a useful experience."),("visited","went to see a place","I visited Mandalay."),("ever","at any time","Have you ever travelled abroad?")]),
        lesson("B1-2", "B1", "Future Plans", "Explain your plans and intentions.", "Use 'going to' for plans and 'will' for quick decisions or predictions.", ["I am going to study tonight.", "We will call you tomorrow.", "They are going to travel next week."], [("plan","something you intend to do","I have a plan."),("tomorrow","the day after today","See you tomorrow."),("probably","very likely","It will probably rain.")]),
        lesson("B2-1", "B2", "Giving Opinions", "Express and support your point of view.", "Use phrases such as 'In my opinion', 'I believe', and 'On the other hand' to organise ideas.", ["In my opinion, practice is essential.", "I see your point; however, I disagree.", "On the other hand, it may cost more."], [("opinion","what someone thinks","What is your opinion?"),("essential","absolutely necessary","Practice is essential."),("whereas","while showing a contrast","I prefer tea, whereas he likes coffee.")]),
        lesson("B2-2", "B2", "Problem Solving", "Describe a problem and possible solutions.", "Use 'could' and 'might' to suggest possibilities. Explain advantages and disadvantages.", ["One possible solution is to work together.", "We could try a different approach.", "This option might save time."], [("solution","an answer to a problem","We need a solution."),("approach","a way of doing something","Let's try another approach."),("advantage","a benefit","One advantage is the low cost.")]),
        lesson("C1-1", "C1", "Nuanced Communication", "Communicate ideas precisely.", "Advanced communication often uses qualifying language to avoid claims that are too absolute.", ["The results appear to indicate a clear trend.", "This is a compelling, albeit limited, argument.", "There is little doubt that context matters."], [("nuance","a small but important difference","The wording has nuance."),("compelling","very convincing","She made a compelling argument."),("albeit","although","The task was difficult, albeit rewarding.")]),
        lesson("C1-2", "C1", "Formal Writing", "Use an appropriate formal register.", "Formal writing favours clear structure, precise vocabulary, and fewer contractions.", ["I am writing to enquire about the position.", "Please find the requested information below.", "I would appreciate your response."], [("enquire","to ask for information","I am writing to enquire."),("regarding","about or concerning","I am contacting you regarding the order."),("appreciate","to be grateful for","I would appreciate your help.")]),
        lesson("C2-1", "C2", "Idiomatic Precision", "Understand subtle meaning and idioms.", "Idioms have meanings that cannot always be understood from their individual words. Consider context and register.", ["The proposal is a double-edged sword.", "Let's not jump to conclusions.", "Her explanation left no room for ambiguity."], [("idiom","an expression with a special meaning","That phrase is an idiom."),("ambiguity","more than one possible meaning","Avoid ambiguity in instructions."),("subtle","not obvious; delicate","There is a subtle difference.")]),
        lesson("C2-2", "C2", "Persuasive Argument", "Build a balanced, convincing argument.", "A strong argument acknowledges opposing views, evaluates evidence, and reaches a measured conclusion.", ["Admittedly, the proposal has limitations.", "Nevertheless, the evidence supports its adoption.", "Taken together, these factors warrant careful consideration."], [("admittedly","used to accept a point is true","Admittedly, it is expensive."),("nevertheless","despite what was just said","It was hard; nevertheless, we continued."),("warrant","to make something necessary or reasonable","The facts warrant further review.")])
    ]
    private static func lesson(_ id: String, _ level: String, _ title: String, _ description: String, _ explanation: String, _ examples: [String], _ words: [(String,String,String)]) -> EFMLesson {
        EFMLesson(id: id, level: level, title: title, description: description, explanation: explanation, examples: examples,
                  words: words.map { EFMWord(word: $0.0, meaning: $0.1, example: $0.2, level: level) })
    }
    static let allWords = lessons.flatMap(\.words)
}

// MARK: - Local progress
@MainActor final class EFMStore: ObservableObject {
    @Published var completedLessons: Set<String> = [] { didSet { save() } }
    @Published var bookmarkedWords: Set<String> = [] { didSet { save() } }
    @Published var quizBest = 0 { didSet { save() } }
    @Published var quizAttempts = 0 { didSet { save() } }
    @Published var studyDays: Set<String> = [] { didSet { save() } }
    private let key = "efm.local.progress.v1"
    private struct Snapshot: Codable { var completedLessons: [String]; var bookmarkedWords: [String]; var quizBest: Int; var quizAttempts: Int; var studyDays: [String] }
    init() { load() }
    func markStudied() { studyDays.insert(Self.dayKey(Date())) }
    func toggleBookmark(_ word: String) { if bookmarkedWords.contains(word) { bookmarkedWords.remove(word) } else { bookmarkedWords.insert(word) } }
    func finishLesson(_ id: String) { completedLessons.insert(id); markStudied() }
    func recordQuiz(_ score: Int) { quizAttempts += 1; quizBest = max(quizBest, score); markStudied() }
    func exportURL() throws -> URL {
        let snapshot = Snapshot(completedLessons: Array(completedLessons), bookmarkedWords: Array(bookmarkedWords), quizBest: quizBest, quizAttempts: quizAttempts, studyDays: Array(studyDays))
        let data = try JSONEncoder.pretty.encode(snapshot)
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("EFM-Backup.json")
        try data.write(to: url, options: .atomic); return url
    }
    func restore(data: Data) throws {
        let s = try JSONDecoder().decode(Snapshot.self, from: data)
        completedLessons = Set(s.completedLessons); bookmarkedWords = Set(s.bookmarkedWords); quizBest = s.quizBest; quizAttempts = s.quizAttempts; studyDays = Set(s.studyDays)
    }
    private func save() {
        let s = Snapshot(completedLessons: Array(completedLessons), bookmarkedWords: Array(bookmarkedWords), quizBest: quizBest, quizAttempts: quizAttempts, studyDays: Array(studyDays))
        if let data = try? JSONEncoder().encode(s) { UserDefaults.standard.set(data, forKey: key) }
    }
    private func load() {
        guard let data = UserDefaults.standard.data(forKey: key), let s = try? JSONDecoder().decode(Snapshot.self, from: data) else { return }
        completedLessons = Set(s.completedLessons); bookmarkedWords = Set(s.bookmarkedWords); quizBest = s.quizBest; quizAttempts = s.quizAttempts; studyDays = Set(s.studyDays)
    }
    static func dayKey(_ date: Date) -> String { let f = DateFormatter(); f.dateFormat = "yyyy-MM-dd"; return f.string(from: date) }
}
private extension JSONEncoder { static var pretty: JSONEncoder { let e = JSONEncoder(); e.outputFormatting = [.prettyPrinted, .sortedKeys]; return e } }

@MainActor final class SpeechService: ObservableObject {
    static let shared = SpeechService()
    private let speaker = AVSpeechSynthesizer()
    func speak(_ text: String, rate: Float = AVSpeechUtteranceDefaultSpeechRate) {
        speaker.stopSpeaking(at: .immediate)
        let utterance = AVSpeechUtterance(string: text); utterance.voice = AVSpeechSynthesisVoice(language: "en-US"); utterance.rate = rate
        speaker.speak(utterance)
    }
    func stop() { speaker.stopSpeaking(at: .immediate) }
}

struct ContentView: View {
    @EnvironmentObject private var reminderManager: ReminderManager
    @AppStorage("efm.hasSeenWelcome") private var hasSeenWelcome = false
    @StateObject private var store = EFMStore()
    var body: some View {
        Group {
            if !hasSeenWelcome { WelcomeView { hasSeenWelcome = true } }
            else {
                TabView {
                    HomeView().tabItem { Label("Home", systemImage: "house.fill") }
                    LessonsView().tabItem { Label("Lessons", systemImage: "book.closed.fill") }
                    VocabularyView().tabItem { Label("Words", systemImage: "character.book.closed.fill") }
                    PracticeView().tabItem { Label("Practice", systemImage: "waveform") }
                    QuizView().tabItem { Label("Quiz", systemImage: "checklist") }
                    ProgressViewScreen().tabItem { Label("Progress", systemImage: "chart.bar.fill") }
                    SettingsView().tabItem { Label("Settings", systemImage: "gearshape.fill") }
                }
                .environmentObject(store)
            }
        }.preferredColorScheme(.light).tint(EFMTheme.blue)
        .task { if reminderManager.isEnabled { await reminderManager.updateReminder(enabled: true) } }
    }
}

struct WelcomeView: View {
    let onContinue: () -> Void
    var body: some View {
        ZStack { EFMTheme.background.ignoresSafeArea(); VStack(spacing: 24) {
            Spacer()
            Image(systemName: "book.closed.fill").font(.system(size: 54)).foregroundStyle(.white).frame(width: 126,height:126).background(LinearGradient(colors:[EFMTheme.blue,EFMTheme.deepBlue],startPoint:.topLeading,endPoint:.bottomTrailing),in:RoundedRectangle(cornerRadius:32)).shadow(color:EFMTheme.blue.opacity(0.25),radius:18,y:10)
            VStack(spacing:8) { Text("EFM").font(.system(size:44,weight:.black,design:.rounded)).foregroundStyle(EFMTheme.deepBlue); Text("English For Me").font(.title3.weight(.semibold)); Text("Learn English. Build Confidence. Every Day.").font(.subheadline).foregroundStyle(EFMTheme.muted).multilineTextAlignment(.center) }
            Spacer()
            Button(action:onContinue) { Text("Get Started").font(.headline).foregroundStyle(.white).frame(maxWidth:.infinity).padding(.vertical,17).background(EFMTheme.blue,in:RoundedRectangle(cornerRadius:18)) }.padding(.bottom,24)
        }.padding(28) }
    }
}

struct HomeView: View {
    @EnvironmentObject var store: EFMStore
    private var percent: Double { EFMContent.lessons.isEmpty ? 0 : Double(store.completedLessons.count) / Double(EFMContent.lessons.count) }
    var body: some View {
        NavigationStack { ScrollView { VStack(alignment:.leading,spacing:18) {
            VStack(alignment:.leading,spacing:5) { Text("Hello, Learner 👋").foregroundStyle(EFMTheme.muted); Text("Ready to learn today?").font(.title2.bold()).foregroundStyle(EFMTheme.ink) }
            VStack(alignment:.leading,spacing:10) { Text("YOUR LEARNING JOURNEY").font(.caption.bold()).foregroundStyle(.white.opacity(0.8)); Text("Small steps, big progress").font(.title3.bold()).foregroundStyle(.white); Text("Learn from A1 Beginner to C2 Proficiency").font(.subheadline).foregroundStyle(.white.opacity(0.9)); ProgressView(value:percent).tint(.white); Text("\(store.completedLessons.count) of \(EFMContent.lessons.count) lessons completed").font(.caption).foregroundStyle(.white.opacity(0.9)) }
                .padding(20).background(LinearGradient(colors:[EFMTheme.blue,EFMTheme.deepBlue],startPoint:.topLeading,endPoint:.bottomTrailing),in:RoundedRectangle(cornerRadius:24))
            Text("Continue learning").font(.title3.bold()).foregroundStyle(EFMTheme.ink)
            ForEach(EFMContent.lessons.prefix(3)) { lesson in NavigationLink { LessonDetailView(lesson:lesson) } label: { LessonRow(lesson:lesson,done:store.completedLessons.contains(lesson.id)) } }
            HStack { Label("Daily goal",systemImage:"target").font(.headline); Spacer(); Text("15 minutes").foregroundStyle(EFMTheme.muted) }.padding().background(.white,in:RoundedRectangle(cornerRadius:18))
        }.padding(18) }.background(EFMTheme.background).navigationTitle("EFM").navigationBarTitleDisplayMode(.inline) }
    }
}

struct LessonsView: View {
    @EnvironmentObject var store: EFMStore
    private let levels = ["A1","A2","B1","B2","C1","C2"]
    var body: some View {
        NavigationStack { List { ForEach(levels,id:\.self) { level in Section(level + " · " + levelName(level)) { ForEach(EFMContent.lessons.filter{$0.level == level}) { lesson in NavigationLink { LessonDetailView(lesson:lesson) } label: { LessonRow(lesson:lesson,done:store.completedLessons.contains(lesson.id)) } } } } }.scrollContentBackground(.hidden).background(EFMTheme.background).navigationTitle("Lessons") }
    }
    private func levelName(_ s:String)->String { ["A1":"Beginner","A2":"Elementary","B1":"Intermediate","B2":"Upper Intermediate","C1":"Advanced","C2":"Proficiency"][s] ?? "" }
}

struct LessonRow: View {
    let lesson: EFMLesson; let done: Bool
    var body: some View { HStack(spacing:12) { Text(lesson.level).font(.headline).foregroundStyle(.white).frame(width:46,height:46).background(EFMTheme.blue,in:RoundedRectangle(cornerRadius:13)); VStack(alignment:.leading,spacing:4) { Text(lesson.title).font(.headline).foregroundStyle(EFMTheme.ink); Text(lesson.description).font(.caption).foregroundStyle(EFMTheme.muted).lineLimit(2) }; Spacer(); if done { Image(systemName:"checkmark.circle.fill").foregroundStyle(.green) } else { Image(systemName:"chevron.right").font(.caption).foregroundStyle(EFMTheme.muted) } }.padding(.vertical,5) }
}

struct LessonDetailView: View {
    let lesson: EFMLesson
    @EnvironmentObject var store: EFMStore
    var body: some View {
        ScrollView { VStack(alignment:.leading,spacing:18) {
            Text(lesson.level).font(.headline).foregroundStyle(.white).padding(.horizontal,14).padding(.vertical,8).background(EFMTheme.blue,in:Capsule())
            Text(lesson.title).font(.largeTitle.bold()).foregroundStyle(EFMTheme.ink)
            Text(lesson.description).foregroundStyle(EFMTheme.muted)
            GroupBox("Learn") { Text(lesson.explanation).frame(maxWidth:.infinity,alignment:.leading).padding(.vertical,5) }
            GroupBox("Examples · Listen") { VStack(alignment:.leading,spacing:12) { ForEach(lesson.examples,id:\.self) { line in HStack { Text(line); Spacer(); Button { SpeechService.shared.speak(line) } label:{ Image(systemName:"speaker.wave.2.fill") } } } }.frame(maxWidth:.infinity,alignment:.leading).padding(.vertical,5) }
            GroupBox("Key vocabulary") { VStack(alignment:.leading,spacing:12) { ForEach(lesson.words) { w in VStack(alignment:.leading,spacing:3) { Text(w.word).font(.headline).foregroundStyle(EFMTheme.deepBlue); Text(w.meaning); Text(w.example).font(.caption).foregroundStyle(EFMTheme.muted) } } }.frame(maxWidth:.infinity,alignment:.leading).padding(.vertical,5) }
            Button { store.finishLesson(lesson.id) } label: { Label(store.completedLessons.contains(lesson.id) ? "Completed" : "Mark as completed",systemImage:"checkmark.circle.fill").font(.headline).foregroundStyle(.white).frame(maxWidth:.infinity).padding().background(store.completedLessons.contains(lesson.id) ? Color.green : EFMTheme.blue,in:RoundedRectangle(cornerRadius:16)) }
        }.padding(18) }.background(EFMTheme.background).navigationTitle("Lesson").navigationBarTitleDisplayMode(.inline)
    }
}

struct VocabularyView: View {
    @EnvironmentObject var store: EFMStore
    @State private var search = ""
    @State private var savedOnly = false
    private var words:[EFMWord] { EFMContent.allWords.filter { (search.isEmpty || $0.word.localizedCaseInsensitiveContains(search) || $0.meaning.localizedCaseInsensitiveContains(search)) && (!savedOnly || store.bookmarkedWords.contains($0.word)) } }
    var body: some View {
        NavigationStack { List { Section { Toggle("Saved words only",isOn:$savedOnly) }; Section("Vocabulary · \(words.count)") { ForEach(words) { word in VStack(alignment:.leading,spacing:6) { HStack { Text(word.word).font(.headline).foregroundStyle(EFMTheme.deepBlue); Spacer(); Button { SpeechService.shared.speak(word.word) } label:{Image(systemName:"speaker.wave.2.fill")}; Button { store.toggleBookmark(word.word) } label:{Image(systemName:store.bookmarkedWords.contains(word.word) ? "bookmark.fill":"bookmark").foregroundStyle(EFMTheme.blue)} }; Text(word.meaning); Text(word.example).font(.caption).foregroundStyle(EFMTheme.muted); Text(word.level).font(.caption2.bold()).foregroundStyle(EFMTheme.blue) }.padding(.vertical,5) } } }.searchable(text:$search,prompt:"Search English words").scrollContentBackground(.hidden).background(EFMTheme.background).navigationTitle("Vocabulary") }
    }
}

struct PracticeView: View {
    @State private var index = 0
    private let phrases = ["Hello, how are you today?","Could you please help me?","I would like to improve my English.","What time does the bus leave?","Thank you for your patience.","Could you say that again, please?"]
    var body: some View { NavigationStack { VStack(spacing:22) { Spacer(); Text("SPEAKING & LISTENING").font(.caption.bold()).foregroundStyle(EFMTheme.blue); Text("Listen and repeat").font(.largeTitle.bold()).foregroundStyle(EFMTheme.ink); Text("Play the sentence, listen carefully, and repeat it aloud.").multilineTextAlignment(.center).foregroundStyle(EFMTheme.muted); Text(phrases[index]).font(.title2.weight(.semibold)).multilineTextAlignment(.center).padding(24).frame(maxWidth:.infinity).background(.white,in:RoundedRectangle(cornerRadius:22)); Button { SpeechService.shared.speak(phrases[index],rate:0.45) } label:{Label("Listen",systemImage:"speaker.wave.2.fill").font(.headline).foregroundStyle(.white).frame(maxWidth:.infinity).padding().background(EFMTheme.blue,in:RoundedRectangle(cornerRadius:16))}; HStack { Button("Previous") { index = (index - 1 + phrases.count) % phrases.count }.disabled(index == 0); Spacer(); Text("\(index+1) / \(phrases.count)").foregroundStyle(EFMTheme.muted); Spacer(); Button("Next") { index = (index + 1) % phrases.count } }; Spacer() }.padding(24).background(EFMTheme.background).navigationTitle("Practice") } }
}

struct QuizQuestion: Identifiable {
    let id = UUID()
    let prompt: String
    let choices: [String]
    let answer: Int
    let explanation: String
}

struct QuizView: View {
    @EnvironmentObject var store: EFMStore
    @State private var questions: [QuizQuestion] = [
        QuizQuestion(prompt:"Choose the correct greeting in the morning.",choices:["Good night","Good morning","Good evening","Goodbye"],answer:1,explanation:"Good morning is used when greeting someone early in the day."),
        QuizQuestion(prompt:"She ___ English every day.",choices:["study","studying","studies","studied"],answer:2,explanation:"With he, she, or it in the present simple, most verbs take -s."),
        QuizQuestion(prompt:"What does 'opportunity' mean?",choices:["A problem","A chance","A mistake","A journey"],answer:1,explanation:"An opportunity is a chance to do something."),
        QuizQuestion(prompt:"Choose the present perfect sentence.",choices:["I visit Bagan.","I visited Bagan tomorrow.","I have visited Bagan.","I visiting Bagan."],answer:2,explanation:"Present perfect uses have or has plus a past participle."),
        QuizQuestion(prompt:"What does 'nevertheless' mean?",choices:["Because of this","At the same time","Despite that","For example"],answer:2,explanation:"Nevertheless introduces a contrast: despite what was just said.")
    ]
    @State private var current = 0
    @State private var selected: Int?
    @State private var score = 0
    @State private var finished = false
    @State private var answered = false
    var body: some View {
        NavigationStack {
            VStack(alignment:.leading,spacing:20) {
                if finished {
                    Spacer()
                    Image(systemName:"trophy.fill").font(.system(size:56)).foregroundStyle(EFMTheme.blue).frame(maxWidth:.infinity)
                    Text("Quiz completed!").font(.largeTitle.bold()).frame(maxWidth:.infinity)
                    Text("Your score: \(score) / \(questions.count)").font(.title2).frame(maxWidth:.infinity)
                    Text("Best score: \(store.quizBest)%").foregroundStyle(EFMTheme.muted).frame(maxWidth:.infinity)
                    Button("Try again") { restart() }.buttonStyle(EFMPrimaryButton())
                    Spacer()
                } else {
                    HStack { Text("Question \(current+1) of \(questions.count)").font(.subheadline.bold()); Spacer(); Text("Score: \(score)").foregroundStyle(EFMTheme.blue) }
                    ProgressView(value:Double(current+1),total:Double(questions.count)).tint(EFMTheme.blue)
                    Text(questions[current].prompt).font(.title2.bold()).foregroundStyle(EFMTheme.ink)
                    ForEach(questions[current].choices.indices,id:\.self) { i in
                        Button { choose(i) } label: {
                            HStack { Text(questions[current].choices[i]).foregroundStyle(EFMTheme.ink); Spacer(); if selected == i { Image(systemName: i == questions[current].answer ? "checkmark.circle.fill":"xmark.circle.fill").foregroundStyle(i == questions[current].answer ? .green:.red) } }
                            .padding(15).background(selected == i ? EFMTheme.paleBlue : .white,in:RoundedRectangle(cornerRadius:15)).overlay(RoundedRectangle(cornerRadius:15).stroke(selected == i ? EFMTheme.blue : EFMTheme.paleBlue,lineWidth:1))
                        }.disabled(answered)
                    }
                    if answered {
                        Text(questions[current].explanation).font(.subheadline).foregroundStyle(EFMTheme.muted).padding(12).frame(maxWidth:.infinity,alignment:.leading).background(.white,in:RoundedRectangle(cornerRadius:14))
                        Button(current == questions.count-1 ? "See results":"Next question") { next() }.buttonStyle(EFMPrimaryButton())
                    }
                    Spacer()
                }
            }.padding(20).background(EFMTheme.background).navigationTitle("English Quiz")
        }
    }
    private func choose(_ index:Int) { guard !answered else { return }; selected = index; answered = true; if index == questions[current].answer { score += 1 } }
    private func next() { if current == questions.count-1 { finished = true; store.recordQuiz(Int((Double(score)/Double(questions.count)*100).rounded())) } else { current += 1; selected = nil; answered = false } }
    private func restart() { current = 0; score = 0; selected = nil; answered = false; finished = false }
}

struct EFMPrimaryButton: ButtonStyle {
    func makeBody(configuration:Configuration)->some View { configuration.label.font(.headline).foregroundStyle(.white).frame(maxWidth:.infinity).padding(15).background(EFMTheme.blue.opacity(configuration.isPressed ? 0.8:1),in:RoundedRectangle(cornerRadius:16)) }
}

struct ProgressViewScreen: View {
    @EnvironmentObject var store: EFMStore
    var body: some View { NavigationStack { ScrollView { VStack(alignment:.leading,spacing:18) {
        Text("Your learning progress").font(.title2.bold()).foregroundStyle(EFMTheme.ink)
        stat("Lessons completed","\(store.completedLessons.count) / \(EFMContent.lessons.count)","book.fill")
        stat("Saved vocabulary","\(store.bookmarkedWords.count)","bookmark.fill")
        stat("Quiz attempts","\(store.quizAttempts)","checklist")
        stat("Best quiz score","\(store.quizBest)%","trophy.fill")
        stat("Learning days","\(store.studyDays.count)","calendar")
        Text("Lesson completion").font(.headline); ProgressView(value:Double(store.completedLessons.count),total:Double(EFMContent.lessons.count)).tint(EFMTheme.blue)
    }.padding(18) }.background(EFMTheme.background).navigationTitle("My Progress") } }
    private func stat(_ title:String,_ value:String,_ icon:String)->some View { HStack { Image(systemName:icon).foregroundStyle(EFMTheme.blue).frame(width:42,height:42).background(EFMTheme.paleBlue,in:RoundedRectangle(cornerRadius:12)); Text(title).foregroundStyle(EFMTheme.ink); Spacer(); Text(value).font(.headline).foregroundStyle(EFMTheme.deepBlue) }.padding(14).background(.white,in:RoundedRectangle(cornerRadius:17)) }
}

struct SettingsView: View {
    @EnvironmentObject private var store: EFMStore
    @EnvironmentObject private var reminderManager: ReminderManager
    @State private var exportURL: URL?
    @State private var showingExporter = false
    @State private var showingImporter = false
    @State private var statusMessage = ""
    var body: some View {
        NavigationStack { Form {
            Section("Daily learning reminder") {
                Toggle("Enable reminder",isOn:$reminderManager.isEnabled).onChange(of:reminderManager.isEnabled) { enabled in Task { await reminderManager.updateReminder(enabled:enabled) } }
                DatePicker("Reminder time",selection:$reminderManager.reminderTime,displayedComponents:.hourAndMinute).onChange(of:reminderManager.reminderTime) { _ in Task { await reminderManager.updateReminder(enabled:reminderManager.isEnabled) } }
                Text("EFM uses a local notification. Allow notifications when iPhone asks.").font(.caption).foregroundStyle(EFMTheme.muted)
            }
            Section("Backup & Restore") {
                Button { do { exportURL = try store.exportURL(); showingExporter = true } catch { statusMessage = "Could not create backup." } } label:{Label("Export backup",systemImage:"square.and.arrow.up")}
                Button { showingImporter = true } label:{Label("Restore from backup",systemImage:"square.and.arrow.down")}
                if !statusMessage.isEmpty { Text(statusMessage).font(.caption).foregroundStyle(EFMTheme.muted) }
            }
            Section("About EFM") { LabeledContent("App",value:"EFM – English For Me"); LabeledContent("Learning path",value:"A1 – C2"); LabeledContent("Version",value:"1.1") }
        }.navigationTitle("Settings")
        .sheet(isPresented:$showingExporter) { if let url = exportURL { ShareSheet(url:url) } }
        .fileImporter(isPresented:$showingImporter,allowedContentTypes:[.json],allowsMultipleSelection:false) { result in
            do { guard let url = try result.get().first else { return }; let access = url.startAccessingSecurityScopedResource(); defer { if access { url.stopAccessingSecurityScopedResource() } }; try store.restore(data:Data(contentsOf:url)); statusMessage = "Backup restored successfully." } catch { statusMessage = "Restore failed. Please choose a valid EFM backup." }
        }
        }
    }
}

struct ShareSheet: UIViewControllerRepresentable {
    let url: URL
    func makeUIViewController(context:Context)->UIActivityViewController { UIActivityViewController(activityItems:[url],applicationActivities:nil) }
    func updateUIViewController(_ controller:UIActivityViewController,context:Context) {}
}
