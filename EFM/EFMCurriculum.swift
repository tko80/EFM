import Foundation

struct EFMWord: Identifiable, Codable, Hashable {
    var id: String { word + "-" + level }
    let word: String
    let phonetic: String
    let meaning: String
    let myanmar: String
    let example: String
    let level: String
}

struct EFMPracticeTask: Identifiable, Hashable {
    let id = UUID()
    let question: String
    let hint: String
    let options: [String]
    let correctIndex: Int
    let explanation: String
}

struct EFMLesson: Identifiable, Hashable {
    let id: String
    let level: String
    let track: String
    let moduleNumber: String
    let title: String
    let myanmarTitle: String
    let durationMinutes: Int
    let description: String
    let grammarFocus: String
    let explanation: String
    let myanmarSummary: String
    let formulas: [String]
    let examples: [(en: String, mm: String)]
    let words: [EFMWord]
    let miniQuiz: [EFMPracticeTask]

    static func == (lhs: EFMLesson, rhs: EFMLesson) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}

struct EFMLevelInfo: Identifiable {
    var id: String { code }
    let code: String
    let trackName: String
    let title: String
    let myanmarName: String
    let summary: String
}

struct QuizQuestion: Identifiable {
    let id = UUID()
    let level: String
    let prompt: String
    let choices: [String]
    let answer: Int
    let explanation: String
}

struct SpeakingPhrase: Identifiable {
    let id = UUID()
    let level: String
    let category: String
    let english: String
    let myanmar: String
    let tip: String
}

enum EFMContent {
    static let levels: [EFMLevelInfo] = [
        EFMLevelInfo(code: "A1", trackName: "Basic", title: "Beginner", myanmarName: "အခြေခံအဆင့် (၁)", summary: "Greetings, To-Be verbs, everyday nouns, and simple introductions."),
        EFMLevelInfo(code: "A2", trackName: "Basic+", title: "Elementary", myanmarName: "အခြေခံအဆင့် (၂)", summary: "Daily routines, past events, directions, and shopping conversations."),
        EFMLevelInfo(code: "B1", trackName: "Intermediate", title: "Intermediate", myanmarName: "အလယ်အလတ်အဆင့် (၁)", summary: "Experiences, future plans, modal verbs, and workplace communication."),
        EFMLevelInfo(code: "B2", trackName: "Upper-Int", title: "Upper Intermediate", myanmarName: "အလယ်အလတ်အဆင့် (၂)", summary: "Conditionals, expressing opinions, problem solving, and structured writing."),
        EFMLevelInfo(code: "C1", trackName: "Advanced", title: "Advanced", myanmarName: "အဆင့်မြင့်အဆင့် (၁)", summary: "Nuanced expressions, formal correspondence, passive & complex clauses."),
        EFMLevelInfo(code: "C2", trackName: "Mastery", title: "Proficiency", myanmarName: "ကျွမ်းကျင်အဆင့် (၂)", summary: "Idiomatic precision, persuasive rhetoric, and executive-level fluency.")
    ]

    static let lessons: [EFMLesson] = [
        // A1 - Basic
        EFMLesson(
            id: "A1-1",
            level: "A1",
            track: "Basic",
            moduleNumber: "Module 1.1",
            title: "Be-Verbs & Introductions",
            myanmarTitle: "မိတ်ဆက်ခြင်းနှင့် Verb To Be",
            durationMinutes: 12,
            description: "Introduce yourself clearly using am, is, and are.",
            grammarFocus: "Subject Pronouns + am / is / are",
            explanation: "Use 'I am (I'm)' for yourself, 'He/She/It is' for one person or thing, and 'You/We/They are' for plural subjects or 'you'.",
            myanmarSummary: "မိမိကိုယ်ကို မိတ်ဆက်ရာတွင် I am / My name is ကို အသုံးပြုပြီး အများကိန်းနှင့် You အတွက် are ကို သုံးပါသည်။",
            formulas: [
                "I + am (I'm) + Name / Role",
                "He / She / It + is (He's / She's)",
                "You / We / They + are (You're / We're)"
            ],
            examples: [
                ("Hello, my name is Min.", "မင်္ဂလာပါ၊ ကျွန်တော့်နာမည် မင်း ဖြစ်ပါတယ်။"),
                ("I am a student from Myanmar.", "ကျွန်တော်က မြန်မာနိုင်ငံက ကျောင်းသားတစ်ယောက်ပါ။"),
                ("She is my English teacher.", "သူမက ကျွန်တော့်ရဲ့ အင်္ဂလိပ်စာ ဆရာမပါ။"),
                ("We are ready to learn today.", "ဒီနေ့ သင်ခန်းစာစဖို့ ကျွန်တော်တို့ အဆင်သင့်ဖြစ်ပါပြီ။")
            ],
            words: [
                EFMWord(word: "introduce", phonetic: "/ˌɪn.trəˈdjuːs/", meaning: "to tell someone your name or background", myanmar: "မိတ်ဆက်ပေးသည်", example: "Let me introduce myself.", level: "A1"),
                EFMWord(word: "student", phonetic: "/ˈstjuː.dənt/", meaning: "a person who is studying", myanmar: "ကျောင်းသား/ကျောင်းသူ", example: "I am an English student.", level: "A1"),
                EFMWord(word: "ready", phonetic: "/ˈred.i/", meaning: "prepared for an activity", myanmar: "အဆင်သင့်ဖြစ်သော", example: "Are you ready to start?", level: "A1")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "My name ___ Aung Aung.", hint: "Singular noun (My name)", options: ["am", "is", "are"], correctIndex: 1, explanation: "'My name' is singular, so we use 'is'."),
                EFMPracticeTask(question: "We ___ happy to study English.", hint: "Plural subject (We)", options: ["am", "is", "are"], correctIndex: 2, explanation: "With 'We', always use 'are'.")
            ]
        ),
        EFMLesson(
            id: "A1-2",
            level: "A1",
            track: "Basic",
            moduleNumber: "Module 1.2",
            title: "Polite Greetings & Questions",
            myanmarTitle: "ယဉ်ကျေးစွာ နှုတ်ဆက်ခြင်းနှင့် အမေးဝါကျများ",
            durationMinutes: 10,
            description: "Greet people at different times of day and ask basic questions.",
            grammarFocus: "Wh- Questions (What, Where, How)",
            explanation: "Use 'Good morning' before 12:00 PM, 'Good afternoon' in the afternoon, and 'Good evening' after 6:00 PM. Use 'Where are you from?' to ask someone's hometown or country.",
            myanmarSummary: "အချိန်အလိုက် နှုတ်ဆက်စကားများနှင့် Where / What / How အမေးစကားလုံးများကို ယဉ်ကျေးစွာ အသုံးပြုနည်း။",
            formulas: [
                "How + are + you?",
                "Where + are + you + from?",
                "What + do + you + do?"
            ],
            examples: [
                ("Good morning! How are you today?", "မင်္ဂလာနံနက်ခင်းပါ။ ဒီနေ့ နေကောင်းပါသလား။"),
                ("I'm doing great, thank you. And you?", "အဆင်ပြေပါတယ်၊ ကျေးဇူးပါ။ ခင်ဗျားရော။"),
                ("Where are you from?", "ဘယ်ဇာတိလဲခင်ဗျာ။"),
                ("Nice to meet you!", "တွေ့ရတာ ဝမ်းသာပါတယ်။")
            ],
            words: [
                EFMWord(word: "greeting", phonetic: "/ˈɡriː.tɪŋ/", meaning: "a polite word or sign of welcome", myanmar: "နှုတ်ဆက်စကား", example: "'Hello' is a friendly greeting.", level: "A1"),
                EFMWord(word: "polite", phonetic: "/pəˈlaɪt/", meaning: "having good manners and respect", myanmar: "ယဉ်ကျေးသော", example: "Please use polite words.", level: "A1"),
                EFMWord(word: "hometown", phonetic: "/ˈhəʊm.taʊn/", meaning: "the town or city where you grew up", myanmar: "ဇာတိမြို့", example: "Mandalay is my hometown.", level: "A1")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "___ are you from?", hint: "Asking about a place", options: ["What", "Where", "Who"], correctIndex: 1, explanation: "'Where' asks about location or origin."),
                EFMPracticeTask(question: "Which greeting is best at 8:30 AM?", hint: "Morning time", options: ["Good evening", "Good night", "Good morning"], correctIndex: 2, explanation: "'Good morning' is used in the morning.")
            ]
        ),
        EFMLesson(
            id: "A1-3",
            level: "A1",
            track: "Basic",
            moduleNumber: "Module 1.3",
            title: "Articles (A, An, The) & Everyday Objects",
            myanmarTitle: "A, An, The အသုံးအနှုန်းနှင့် နေ့စဉ်သုံးပစ္စည်းများ",
            durationMinutes: 12,
            description: "Know when to use a, an, or the before nouns.",
            grammarFocus: "Indefinite (a/an) vs Definite (the) Articles",
            explanation: "Use 'a' before consonant sounds (a book, a university) and 'an' before vowel sounds (an apple, an hour). Use 'the' when both speaker and listener know the exact item.",
            myanmarSummary: "ဗျည်းသံရှေ့တွင် a၊ သရသံ (a, e, i, o, u အသံ) ရှေ့တွင် an နှင့် တိကျသေချာသော အရာအတွက် the ကို သုံးပါ။",
            formulas: [
                "a + consonant sound (a pen, a phone)",
                "an + vowel sound (an umbrella, an email)",
                "the + specific noun (the sun, the door)"
            ],
            examples: [
                ("I have a notebook and an umbrella.", "ကျွန်တော့်မှာ မှတ်စုစာအုပ်တစ်အုပ်နဲ့ ထီးတစ်လက် ရှိပါတယ်။"),
                ("She sends an email every morning.", "သူမက မနက်တိုင်း အီးမေးလ်တစ်စောင် ပို့ပါတယ်။"),
                ("Please close the door.", "ကျေးဇူးပြု၍ တံခါးကို ပိတ်ပေးပါ။")
            ],
            words: [
                EFMWord(word: "umbrella", phonetic: "/ʌmˈbrel.ə/", meaning: "an object used for protection against rain", myanmar: "ထီး", example: "Take an umbrella; it might rain.", level: "A1"),
                EFMWord(word: "notebook", phonetic: "/ˈnəʊt.bʊk/", meaning: "a small book for writing notes", myanmar: "မှတ်စုစာအုပ်", example: "Write new words in your notebook.", level: "A1")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "She is eating ___ apple.", hint: "Starts with vowel sound /æ/", options: ["a", "an", "the"], correctIndex: 1, explanation: "'Apple' begins with a vowel sound, so use 'an'."),
                EFMPracticeTask(question: "He needs ___ new phone.", hint: "Consonant sound /n/", options: ["a", "an", "are"], correctIndex: 0, explanation: "'New' starts with a consonant sound, so use 'a'.")
            ]
        ),

        // A2 - Basic+
        EFMLesson(
            id: "A2-1",
            level: "A2",
            track: "Basic+",
            moduleNumber: "Module 2.1",
            title: "Daily Routines (Present Simple)",
            myanmarTitle: "နေ့စဉ်လုပ်ရိုးလုပ်စဉ်များ (Present Simple)",
            durationMinutes: 15,
            description: "Describe habits, schedules, and regular routines accurately.",
            grammarFocus: "Present Simple (+s / +es for He/She/It)",
            explanation: "Use the Present Simple for habits and facts. Add -s or -es to the verb when the subject is he, she, or it. Use 'don't' or 'doesn't' for negatives.",
            myanmarSummary: "နေ့စဉ်ပုံမှန်လုပ်ဆောင်မှုများအတွက် Present Simple ကို သုံးပြီး He/She/It နောက်က ကြိယာတွင် -s/-es ထည့်ရပါမည်။",
            formulas: [
                "I / You / We / They + Verb 1 (I wake up at 6 AM.)",
                "He / She / It + Verb 1 + s/es (She studies daily.)",
                "Negative: don't / doesn't + Verb 1"
            ],
            examples: [
                ("I wake up at six o'clock every morning.", "ကျွန်တော် မနက်တိုင်း ၆ နာရီ အိပ်ရာထပါတယ်။"),
                ("He drinks coffee before work.", "သူက အလုပ်မသွားခင် ကော်ဖီသောက်လေ့ရှိတယ်။"),
                ("They don't work on Sundays.", "သူတို့ တနင်္ဂနွေနေ့တွေမှာ အလုပ်မလုပ်ကြပါဘူး။")
            ],
            words: [
                EFMWord(word: "routine", phonetic: "/ruːˈtiːn/", meaning: "a regular way of doing things", myanmar: "နေ့စဉ်လုပ်ရိုးလုပ်စဉ်", example: "A good morning routine boosts focus.", level: "A2"),
                EFMWord(word: "usually", phonetic: "/ˈjuː.ʒu.ə.li/", meaning: "in the way that most often happens", myanmar: "ပုံမှန်အားဖြင့်", example: "I usually take the bus to work.", level: "A2"),
                EFMWord(word: "schedule", phonetic: "/ˈʃed.juːl/", meaning: "a plan of activities and times", myanmar: "အချိန်ဇယား", example: "My class schedule is busy today.", level: "A2")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "She ___ English for 30 minutes every night.", hint: "Subject is 'She'", options: ["practise", "practises", "practising"], correctIndex: 1, explanation: "Add -s to the verb after 'She' in Present Simple."),
                EFMPracticeTask(question: "They ___ eat fast food very often.", hint: "Plural negative", options: ["doesn't", "don't", "aren't"], correctIndex: 1, explanation: "Use 'don't' + base verb with 'They'.")
            ]
        ),
        EFMLesson(
            id: "A2-2",
            level: "A2",
            track: "Basic+",
            moduleNumber: "Module 2.2",
            title: "Past Simple & Telling Stories",
            myanmarTitle: "အတိတ်ကာလအကြောင်း ပြောဆိုခြင်း (Past Simple)",
            durationMinutes: 15,
            description: "Talk about finished actions in the past using regular and irregular verbs.",
            grammarFocus: "Verb 2 (Regular -ed & Irregular Verbs)",
            explanation: "Use Past Simple for actions completed at a specific time in the past (yesterday, last week, in 2024). Regular verbs add -ed, while irregular verbs change form (go → went, see → saw).",
            myanmarSummary: "ပြီးဆုံးသွားပြီဖြစ်သော အတိတ်အဖြစ်အပျက်များအတွက် Verb 2 (Past Simple) ကို အသုံးပြုပါသည်။",
            formulas: [
                "Positive: Subject + Verb 2 (I visited Yangon.)",
                "Negative: Subject + didn't + Verb 1 (I didn't go.)",
                "Question: Did + Subject + Verb 1?"
            ],
            examples: [
                ("Yesterday, I studied three new grammar rules.", "မနေ့က ကျွန်တော် သဒ္ဒါစည်းမျဉ်းအသစ် ၃ ခု လေ့လာခဲ့တယ်။"),
                ("We went to the market early in the morning.", "ကျွန်တော်တို့ မနက်အစောကြီး ဈေးသွားခဲ့ကြတယ်။"),
                ("Did you finish your homework last night?", "မနေ့ညက အိမ်စာပြီးခဲ့ရဲ့လား။")
            ],
            words: [
                EFMWord(word: "yesterday", phonetic: "/ˈjes.tə.deɪ/", meaning: "on the day before today", myanmar: "မနေ့က", example: "We arrived yesterday afternoon.", level: "A2"),
                EFMWord(word: "remember", phonetic: "/rɪˈmem.bər/", meaning: "to keep a fact or event in your mind", myanmar: "မှတ်မိသည်", example: "I remember our first lesson.", level: "A2")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "We ___ a great movie last night.", hint: "Past form of 'see'", options: ["see", "saw", "seen"], correctIndex: 1, explanation: "'Saw' is the Past Simple form of 'see'."),
                EFMPracticeTask(question: "Did she ___ the email yesterday?", hint: "After 'Did', use base verb", options: ["send", "sent", "sending"], correctIndex: 0, explanation: "In Past Simple questions with 'Did', the main verb stays in base form (send).")
            ]
        ),

        // B1 - Intermediate
        EFMLesson(
            id: "B1-1",
            level: "B1",
            track: "Intermediate",
            moduleNumber: "Module 3.1",
            title: "Present Perfect: Life Experiences",
            myanmarTitle: "အတွေ့အကြုံများကို ဖော်ပြခြင်း (Present Perfect)",
            durationMinutes: 16,
            description: "Connect past experiences with the present using have/has + past participle.",
            grammarFocus: "have / has + Verb 3 (ever, never, already, yet)",
            explanation: "Use the Present Perfect when the exact time is not stated or when a past action still affects the present. Use 'for' with a duration and 'since' with a starting point.",
            myanmarSummary: "အချိန်အတိအကျ မဖော်ပြဘဲ ဘဝအတွေ့အကြုံများနှင့် ယခုထိ ဆက်စပ်နေသော အကြောင်းအရာများအတွက် have/has + V3 ကို သုံးပါ။",
            formulas: [
                "Have / Has + Verb 3 (I have visited Bagan.)",
                "Have you ever + Verb 3...?",
                "for + period (for two years) | since + start time (since 2023)"
            ],
            examples: [
                ("I have lived in Yangon for three years.", "ကျွန်တော် ရန်ကုန်မှာ နေလာတာ ၃ နှစ်ရှိပါပြီ။"),
                ("Have you ever spoken English with a foreigner?", "နိုင်ငံခြားသားတစ်ယောက်နဲ့ အင်္ဂလိပ်လို စကားပြောဖူးပါသလား။"),
                ("She has already completed six modules.", "သူမက သင်ခန်းစာအပိုင်း ၆ ခုကို ပြီးမြောက်ထားပြီးပါပြီ။")
            ],
            words: [
                EFMWord(word: "experience", phonetic: "/ɪkˈspɪə.ri.əns/", meaning: "knowledge or skill gained over time", myanmar: "အတွေ့အကြုံ", example: "Teaching gave her valuable experience.", level: "B1"),
                EFMWord(word: "achieve", phonetic: "/əˈtʃiːv/", meaning: "to succeed in reaching a goal", myanmar: "အောင်မြင်စွာ ရရှိသည်", example: "You can achieve fluency with daily practice.", level: "B1"),
                EFMWord(word: "abroad", phonetic: "/əˈbrɔːd/", meaning: "in or to a foreign country", myanmar: "နိုင်ငံရပ်ခြားသို့", example: "He plans to study abroad next year.", level: "B1")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "She ___ worked at this company since 2022.", hint: "Singular subject + Present Perfect", options: ["have", "has", "was"], correctIndex: 1, explanation: "Use 'has' with 'She' in Present Perfect."),
                EFMPracticeTask(question: "Have you ___ tried Burmese tea leaf salad?", hint: "Asking about life experience", options: ["ever", "since", "yesterday"], correctIndex: 0, explanation: "'Ever' means 'at any time in your life' in questions.")
            ]
        ),
        EFMLesson(
            id: "B1-2",
            level: "B1",
            track: "Intermediate",
            moduleNumber: "Module 3.2",
            title: "Modal Verbs for Advice & Obligation",
            myanmarTitle: "အကြံပြုခြင်းနှင့် လုပ်ဆောင်ရန်တာဝန် (Modal Verbs)",
            durationMinutes: 15,
            description: "Use should, must, have to, and might naturally in daily and work contexts.",
            grammarFocus: "should / must / have to / might + Base Verb",
            explanation: "Modal verbs never change form and are followed directly by the base verb (without 'to', except 'have to'). Use 'should' for advice, 'must/have to' for necessity, and 'might' for possibility.",
            myanmarSummary: "အကြံပေးရန် should၊ မဖြစ်မနေလုပ်ရန် must / have to နှင့် ဖြစ်နိုင်ခြေအတွက် might တို့ကို Base Verb နှင့် တွဲသုံးပါ။",
            formulas: [
                "Advice: Subject + should + Verb 1",
                "Strong necessity: Subject + must / have to + Verb 1",
                "Possibility: Subject + might / could + Verb 1"
            ],
            examples: [
                ("You should review new vocabulary every evening.", "ညနေတိုင်း ဝေါဟာရအသစ်တွေကို ပြန်လေ့ကျင့်သင့်ပါတယ်။"),
                ("Employees must submit the report by Friday.", "ဝန်ထမ်းများသည် သောကြာနေ့နောက်ဆုံးထားပြီး အစီရင်ခံစာ တင်ရပါမည်။"),
                ("It might rain later, so bring a jacket.", "နောက်ပိုင်း မိုးရွာနိုင်တာမို့ အနွေးထည်ယူသွားပါ။")
            ],
            words: [
                EFMWord(word: "recommend", phonetic: "/ˌrek.əˈmend/", meaning: "to suggest something as good or suitable", myanmar: "အကြံပြုသည်", example: "I recommend reading for 15 minutes daily.", level: "B1"),
                EFMWord(word: "deadline", phonetic: "/ˈded.laɪn/", meaning: "a time by which something must be finished", myanmar: "နောက်ဆုံးသတ်မှတ်ချိန်", example: "We met the project deadline.", level: "B1")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "You look tired. You ___ get some rest.", hint: "Friendly advice", options: ["should", "might to", "musted"], correctIndex: 0, explanation: "'Should' is used to give advice."),
                EFMPracticeTask(question: "After modal verbs like 'must', we use ___.", hint: "Verb form rule", options: ["to + verb", "verb-ing", "base verb"], correctIndex: 2, explanation: "Modals like must, should, and might are followed by the base verb.")
            ]
        ),

        // B2 - Upper Intermediate
        EFMLesson(
            id: "B2-1",
            level: "B2",
            track: "Upper-Int",
            moduleNumber: "Module 4.1",
            title: "First & Second Conditionals (If-Clauses)",
            myanmarTitle: "အခြေအနေပြ ဝါကျများ (Conditionals)",
            durationMinutes: 18,
            description: "Express real future possibilities and hypothetical situations.",
            grammarFocus: "1st Conditional (Real) vs 2nd Conditional (Unreal)",
            explanation: "Use the First Conditional (If + Present Simple, will + V1) for realistic future outcomes. Use the Second Conditional (If + Past Simple, would + V1) for imaginary or unlikely scenarios.",
            myanmarSummary: "တကယ်ဖြစ်နိုင်ခြေရှိသော အနာဂတ်အတွက် 1st Conditional နှင့် စိတ်ကူးယဉ်/ဖြစ်နိုင်ခြေနည်းသော အခြေအနေအတွက် 2nd Conditional ကို သုံးပါ။",
            formulas: [
                "1st (Real): If + Present Simple, will + Verb 1",
                "2nd (Hypothetical): If + Past Simple, would + Verb 1"
            ],
            examples: [
                ("If you practise consistently, your confidence will grow.", "ပုံမှန်လေ့ကျင့်မယ်ဆိုရင် သင့်ယုံကြည်မှု တိုးတက်လာပါလိမ့်မယ်။"),
                ("If I had more free time, I would learn a third language.", "ကျွန်တော့်မှာ အားလပ်ချိန်ပိုရှိခဲ့ရင် တတိယဘာသာစကားတစ်ခု သင်ဖြစ်မှာပါ။"),
                ("What would you do if you won a scholarship?", "ပညာသင်ဆု ရခဲ့မယ်ဆိုရင် ဘာလုပ်ဖြစ်မလဲ။")
            ],
            words: [
                EFMWord(word: "consistently", phonetic: "/kənˈsɪs.tənt.li/", meaning: "in a steady, reliable way over time", myanmar: "တစိုက်မတ်မတ် / ပုံမှန်", example: "Study consistently rather than once a month.", level: "B2"),
                EFMWord(word: "hypothetical", phonetic: "/ˌhaɪ.pəˈθet.ɪ.kəl/", meaning: "imagined or suggested but not real", myanmar: "စိတ်ကူးဖြင့် မှန်းဆထားသော", example: "Let's consider a hypothetical situation.", level: "B2"),
                EFMWord(word: "outcome", phonetic: "/ˈaʊt.kʌm/", meaning: "the final result of an action or process", myanmar: "ရလဒ်", example: "Hard work leads to a positive outcome.", level: "B2")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "If it rains tomorrow, we ___ the meeting online.", hint: "Real future possibility", options: ["hold", "will hold", "would hold"], correctIndex: 1, explanation: "First Conditional uses 'will + base verb' in the result clause."),
                EFMPracticeTask(question: "If I ___ fluent today, I would apply for that global role.", hint: "Hypothetical present", options: ["am", "were", "will be"], correctIndex: 1, explanation: "Second Conditional uses Past Simple ('were' / 'was') in the if-clause.")
            ]
        ),
        EFMLesson(
            id: "B2-2",
            level: "B2",
            track: "Upper-Int",
            moduleNumber: "Module 4.2",
            title: "Structuring Opinions & Counterarguments",
            myanmarTitle: "ထင်မြင်ချက်များနှင့် ကျိုးကြောင်းပြ ပြောဆိုခြင်း",
            durationMinutes: 16,
            description: "Connect contrasting ideas smoothly in discussions and essays.",
            grammarFocus: "Discourse Markers (However, Whereas, On the other hand)",
            explanation: "Strong B2 speakers organize thoughts clearly using linking phrases. Use 'Furthermore' to add points, 'Whereas' to contrast two facts in one sentence, and 'However' to introduce an opposing view.",
            myanmarSummary: "ဆွေးနွေးငြင်းခုံမှုနှင့် စာစီစာကုံးများတွင် အတွေးအမြင်များကို စနစ်တကျ ချိတ်ဆက်ပြောဆိုနည်း။",
            formulas: [
                "Adding: Furthermore / Moreover, + Clause",
                "Contrasting: Clause A, whereas Clause B.",
                "Balancing: On the one hand..., on the other hand..."
            ],
            examples: [
                ("In my view, self-study builds discipline; however, feedback is equally vital.", "ကျွန်တော့်အမြင်အရ ကိုယ်တိုင်လေ့လာခြင်းက စည်းကမ်းရှိစေပေမယ့် အကြံပြုချက်ရယူခြင်းကလည်း ထပ်တူအရေးကြီးပါတယ်။"),
                ("Online courses offer flexibility, whereas classroom lessons provide face-to-face interaction.", "အွန်လိုင်းသင်တန်းတွေက အချိန်ညှိနှိုင်းရလွယ်ကူပြီး အတန်းတွင်းသင်ခန်းစာတွေကတော့ မျက်နှာချင်းဆိုင် ထိတွေ့ဆက်ဆံမှုကို ပေးစွမ်းပါတယ်။")
            ],
            words: [
                EFMWord(word: "furthermore", phonetic: "/ˌfɜː.ðəˈmɔːr/", meaning: "in addition; more importantly", myanmar: "ထို့အပြင်", example: "The app is free; furthermore, it works offline.", level: "B2"),
                EFMWord(word: "flexibility", phonetic: "/ˌflek.səˈbɪl.ə.ti/", meaning: "the ability to change or adapt easily", myanmar: "လိုက်လျောညီထွေ ပြောင်းလဲနိုင်မှု", example: "Remote work provides greater flexibility.", level: "B2")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "He prefers morning study, ___ his sister studies best at night.", hint: "Direct contrast between two people", options: ["furthermore", "whereas", "therefore"], correctIndex: 1, explanation: "'Whereas' contrasts two clauses within a single sentence."),
                EFMPracticeTask(question: "Which phrase introduces a contrasting point at the start of a sentence?", hint: "Followed by a comma", options: ["However,", "For instance,", "In addition,"], correctIndex: 0, explanation: "'However,' signals contrast with the previous statement.")
            ]
        ),

        // C1 - Advanced
        EFMLesson(
            id: "C1-1",
            level: "C1",
            track: "Advanced",
            moduleNumber: "Module 5.1",
            title: "Nuanced Hedging & Academic Precision",
            myanmarTitle: "တိကျလေးနက်သော အဆင့်မြင့် အသုံးအနှုန်းများ",
            durationMinutes: 18,
            description: "Express complex arguments with appropriate caution, nuance, and authority.",
            grammarFocus: "Hedging Verbs & Concessive Clauses (albeit, notwithstanding)",
            explanation: "At C1 level, speakers avoid overly simplistic generalizations. Using verbs like 'appear to', 'tend to', and conjunctions like 'albeit' makes professional and academic communication more credible.",
            myanmarSummary: "ပညာရပ်ဆိုင်ရာနှင့် လုပ်ငန်းခွင်အဆင့်မြင့် ဆွေးနွေးမှုများတွင် ယုံကြည်စိတ်ချရပြီး လေးနက်သော စကားလုံးများ သုံးစွဲနည်း။",
            formulas: [
                "Hedging: The data appears to suggest that...",
                "Concession: Adjective + albeit + Adjective (effective, albeit demanding)",
                "Emphasis: There is little doubt that..."
            ],
            examples: [
                ("Immersion remains the most effective, albeit challenging, path to fluency.", "ဘာသာစကားဝန်းကျင်ထဲ တိုက်ရိုက်နစ်မြှုပ်လေ့လာခြင်းသည် ခက်ခဲသော်လည်း အထိရောက်ဆုံး နည်းလမ်းဖြစ်နေဆဲပါ။"),
                ("The findings appear to indicate a strong correlation between daily reading and vocabulary depth.", "တွေ့ရှိချက်များအရ နေ့စဉ်စာဖတ်ခြင်းနှင့် ဝေါဟာရကြွယ်ဝမှုကြား ခိုင်မာသော ဆက်စပ်မှုရှိကြောင်း ညွှန်ပြနေပါသည်။")
            ],
            words: [
                EFMWord(word: "albeit", phonetic: "/ɔːlˈbiː.ɪt/", meaning: "although; even though", myanmar: "သော်လည်း / ဖြစ်သော်ငြားလည်း", example: "She made steady, albeit slow, progress.", level: "C1"),
                EFMWord(word: "correlation", phonetic: "/ˌkɒr.əˈleɪ.ʃən/", meaning: "a connection or relationship between two things", myanmar: "အပြန်အလှန် ဆက်စပ်မှု", example: "There is a clear correlation between effort and results.", level: "C1"),
                EFMWord(word: "compelling", phonetic: "/kəmˈpel.ɪŋ/", meaning: "evoking interest or attention in a powerfully irresistible way", myanmar: "ဆွဲဆောင်မှုအားကောင်းသော / ခိုင်လုံသော", example: "He presented a compelling case for reform.", level: "C1")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "It was a short, ___ memorable, presentation.", hint: "Means 'although'", options: ["whereas", "albeit", "therefore"], correctIndex: 1, explanation: "'Albeit' introduces a concessive phrase ('although it was memorable')."),
                EFMPracticeTask(question: "Which phrase makes a claim sound more measured and academic?", hint: "Hedging language", options: ["It proves 100%", "The evidence appears to suggest", "Everyone knows"], correctIndex: 1, explanation: "'The evidence appears to suggest' avoids overgeneralization.")
            ]
        ),
        EFMLesson(
            id: "C1-2",
            level: "C1",
            track: "Advanced",
            moduleNumber: "Module 5.2",
            title: "Executive Correspondence & Inversion",
            myanmarTitle: "တရားဝင် ရုံးသုံးစာရေးသားနည်းနှင့် Inversion သဒ္ဒါ",
            durationMinutes: 18,
            description: "Write polished formal emails and use negative inversion for emphasis.",
            grammarFocus: "Negative Inversion (Not only... but also / Seldom)",
            explanation: "In formal registers, placing a negative or limiting adverb at the beginning of a sentence inverts the subject and auxiliary verb (e.g., 'Not only does it save time...').",
            myanmarSummary: "တရားဝင် အီးမေးလ်များနှင့် အလေးအနက်ထား ပြောဆိုလိုသည့်အခါ Negative Inversion ဝါကျတည်ဆောက်ပုံကို အသုံးပြုနည်း။",
            formulas: [
                "Not only + auxiliary + subject + verb, but also...",
                "Seldom / Rarely + auxiliary + subject + verb...",
                "Formal closing: I would appreciate your prompt feedback."
            ],
            examples: [
                ("Not only does structured practice accelerate learning, but it also prevents burnout.", "စနစ်ကျသော လေ့ကျင့်မှုသည် သင်ယူမှုကို မြန်ဆန်စေရုံသာမက ပင်ပန်းနွမ်းနယ်မှုကိုလည်း ကာကွယ်ပေးပါသည်။"),
                ("I am writing to enquire regarding the upcoming executive workshop.", "မကြာမီကျင်းပမည့် အလုပ်ရုံဆွေးနွေးပွဲနှင့် ပတ်သက်၍ စုံစမ်းမေးမြန်းလိုပါသည်။")
            ],
            words: [
                EFMWord(word: "accelerate", phonetic: "/əkˈsel.ə.reɪt/", meaning: "to happen or make something happen faster", myanmar: "အရှိန်မြှင့်တင်သည်", example: "Daily speaking drills accelerate fluency.", level: "C1"),
                EFMWord(word: "enquire", phonetic: "/ɪnˈkwaɪər/", meaning: "to ask formally for information", myanmar: "တရားဝင် စုံစမ်းမေးမြန်းသည်", example: "We called to enquire about course dates.", level: "C1")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "Not only ___ she speak English, but she also writes articles.", hint: "Inversion with Present Simple", options: ["she does", "does", "is"], correctIndex: 1, explanation: "After 'Not only' at the start of a clause, invert auxiliary 'does' before subject 'she'."),
                EFMPracticeTask(question: "Which opening is most appropriate for a formal business email?", hint: "Formal register", options: ["Hey, tell me about...", "I am writing to enquire about...", "Yo, quick question:"], correctIndex: 1, explanation: "'I am writing to enquire about...' is standard formal business English.")
            ]
        ),

        // C2 - Mastery
        EFMLesson(
            id: "C2-1",
            level: "C2",
            track: "Mastery",
            moduleNumber: "Module 6.1",
            title: "Idiomatic Precision & Subtext",
            myanmarTitle: "အီဒီယမ်အသုံးအနှုန်းများနှင့် နက်နဲသော အဓိပ္ပာယ်ဖော်ဆောင်မှု",
            durationMinutes: 20,
            description: "Interpret subtle nuances, idioms, and register shifts effortlessly.",
            grammarFocus: "High-Register Idioms & Collocations",
            explanation: "C2 mastery involves choosing expressions whose connotation matches the exact social and professional context—distinguishing between literal meaning and implied subtext.",
            myanmarSummary: "စကားလုံးများ၏ တိုက်ရိုက်အဓိပ္ပာယ်ထက် ပိုမိုနက်နဲသော ဆိုလိုရင်းနှင့် အီဒီယမ်အသုံးအနှုန်းများကို အခြေအနေနှင့် လိုက်လျောညီထွေ သုံးစွဲနည်း။",
            formulas: [
                "a double-edged sword (both advantages and risks)",
                "leave no room for ambiguity (completely clear)",
                "read between the lines (understand hidden meaning)"
            ],
            examples: [
                ("Rapid automation is a double-edged sword for traditional industries.", "လျင်မြန်သော အလိုအလျောက်စနစ်သည် မိရိုးဖလာလုပ်ငန်းများအတွက် ကောင်းကျိုးရော ဆိုးကျိုးပါ ဒွန်တွဲနေသော အရာဖြစ်သည်။"),
                ("Her policy brief left no room for ambiguity.", "သူမ၏ မူဝါဒအကျဉ်းချုပ်သည် မရှင်းလင်းမှု လုံးဝမရှိအောင် တိကျပြတ်သားသည်။")
            ],
            words: [
                EFMWord(word: "ambiguity", phonetic: "/ˌæm.bɪˈɡjuː.ə.ti/", meaning: "the state of having more than one possible meaning", myanmar: "မရှင်းလင်းမှု / အဓိပ္ပာယ်နှစ်ခွထွက်မှု", example: "Clear contracts eliminate ambiguity.", level: "C2"),
                EFMWord(word: "subtext", phonetic: "/ˈsʌb.tekst/", meaning: "an underlying and often distinct theme or message", myanmar: "စာကြောင်းနောက်ကွယ်မှ ဆိုလိုရင်း", example: "Always pay attention to the subtext in negotiations.", level: "C2")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "If something is 'a double-edged sword', it ___.", hint: "Has two sides", options: ["is completely harmless", "has both benefits and drawbacks", "is impossible to solve"], correctIndex: 1, explanation: "A double-edged sword brings both positive and negative consequences."),
                EFMPracticeTask(question: "To 'read between the lines' means to ___.", hint: "Look beyond literal words", options: ["read very quickly", "understand an unstated meaning", "skip difficult paragraphs"], correctIndex: 1, explanation: "It means grasping what is implied rather than explicitly stated.")
            ]
        ),
        EFMLesson(
            id: "C2-2",
            level: "C2",
            track: "Mastery",
            moduleNumber: "Module 6.2",
            title: "Persuasive Rhetoric & Critical Synthesis",
            myanmarTitle: "ကျိုးကြောင်းဆီလျော်စွာ စည်းရုံးပြောဆိုခြင်းနှင့် သုံးသပ်ချက်",
            durationMinutes: 20,
            description: "Synthesize competing viewpoints and deliver measured, authoritative conclusions.",
            grammarFocus: "Concessive Framing & Evaluative Adverbials",
            explanation: "Expert communicators acknowledge counter-evidence gracefully ('Admittedly...', 'Granted...') before demonstrating why their thesis remains valid ('Nevertheless...', 'Taken together...').",
            myanmarSummary: "ဆန့်ကျင်ဘက် အမြင်များကို မျှတစွာ လက်ခံသုံးသပ်ပြီးနောက် မိမိ၏ အဓိကအဆိုကို ခိုင်မာစွာ သက်သေပြ နိဂုံးချုပ်နည်း။",
            formulas: [
                "Admittedly, [limitation]. Nevertheless, [core strength].",
                "Taken together, these factors warrant...",
                "Far from undermining X, this reinforces Y."
            ],
            examples: [
                ("Admittedly, initial adoption requires effort; nevertheless, the long-term dividends are substantial.", "ကနဦး စတင်ကျင့်သုံးရာတွင် အားထုတ်မှု လိုအပ်သည်မှာ မှန်သော်လည်း ရေရှည်အကျိုးကျေးဇူးမှာ ကြီးမားလှပါသည်။"),
                ("Taken together, these findings warrant a comprehensive redesign of the curriculum.", "ဤတွေ့ရှိချက်အားလုံးကို ပေါင်းစပ်သုံးသပ်ပါက သင်ရိုးညွှန်းတမ်းကို ဘက်စုံပြန်လည်ပြင်ဆင်ရန် လိုအပ်ကြောင်း ခိုင်လုံစေပါသည်။")
            ],
            words: [
                EFMWord(word: "warrant", phonetic: "/ˈwɒr.ənt/", meaning: "to justify or make a course of action necessary", myanmar: "ခိုင်လုံစေသည် / ထိုက်တန်စေသည်", example: "The situation warrants immediate attention.", level: "C2"),
                EFMWord(word: "synthesis", phonetic: "/ˈsɪn.θə.sɪs/", meaning: "the combination of ideas to form a theory or system", myanmar: "ပေါင်းစပ်သုံးသပ်ချက်", example: "Her essay is a brilliant synthesis of theory and practice.", level: "C2")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "Admittedly, the transition is costly; ___, it is indispensable for growth.", hint: "Introduces a strong counter-balance", options: ["nevertheless", "similarly", "incidentally"], correctIndex: 0, explanation: "'Nevertheless' pivots from an acknowledged limitation to a stronger main point."),
                EFMPracticeTask(question: "Which verb means 'to justify or make necessary' in formal prose?", hint: "Starts with 'w'", options: ["warrant", "wander", "waver"], correctIndex: 0, explanation: "'Warrant' means to justify or call for a particular action.")
            ]
        )
    ]

    static let allWords: [EFMWord] = lessons.flatMap(\.words)

    static let speakingPhrases: [SpeakingPhrase] = [
        SpeakingPhrase(level: "A1", category: "Introductions", english: "Hello, my name is Min. Nice to meet you.", myanmar: "မင်္ဂလာပါ၊ ကျွန်တော့်နာမည် မင်း ပါ။ တွေ့ရတာ ဝမ်းသာပါတယ်။", tip: "Pause slightly after 'Hello' and smile."),
        SpeakingPhrase(level: "A1", category: "Daily Polite", english: "Could you please speak a little more slowly?", myanmar: "ကျေးဇူးပြု၍ နည်းနည်းလေး ပိုဖြည်းဖြည်း ပြောပေးနိုင်မလား။", tip: "Stress 'please' and 'slowly'."),
        SpeakingPhrase(level: "A2", category: "Routines", english: "I usually study English for twenty minutes every evening.", myanmar: "ကျွန်တော် ညနေတိုင်း မိနစ် ၂၀ လောက် အင်္ဂလိပ်စာ ပုံမှန်လေ့လာလေ့ရှိတယ်။", tip: "Link 'twenty_minutes' smoothly."),
        SpeakingPhrase(level: "A2", category: "Directions", english: "Excuse me, could you tell me the way to the train station?", myanmar: "တစ်ဆိတ်လောက်ခင်ဗျာ၊ ဘူတာရုံသွားတဲ့လမ်းကို ပြောပြပေးနိုင်မလား။", tip: "Rise your intonation slightly at the end."),
        SpeakingPhrase(level: "B1", category: "Experience", english: "I have been improving my communication skills step by step.", myanmar: "ကျွန်တော့်ရဲ့ ဆက်သွယ်ပြောဆိုမှု စွမ်းရည်ကို တစ်ဆင့်ချင်း တိုးတက်အောင် လုပ်နေပါတယ်။", tip: "Keep steady rhythm on 'step by step'."),
        SpeakingPhrase(level: "B1", category: "Workplace", english: "Let's schedule a quick meeting to discuss our next steps.", myanmar: "နောက်ထပ်လုပ်ဆောင်မယ့် အဆင့်တွေကို ဆွေးနွေးဖို့ အစည်းအဝေးတိုလေးတစ်ခု စီစဉ်ရအောင်။", tip: "Pronounce 'schedule' clearly."),
        SpeakingPhrase(level: "B2", category: "Opinions", english: "In my opinion, consistent daily practice matters more than talent.", myanmar: "ကျွန်တော့်အမြင်အရ နေ့စဉ်ပုံမှန်လေ့ကျင့်မှုက ပါရမီထက် ပိုအရေးကြီးပါတယ်။", tip: "Pause briefly after 'In my opinion'."),
        SpeakingPhrase(level: "C1", category: "Precision", english: "The results appear to indicate a strong correlation with daily reading.", myanmar: "ရလဒ်များအရ နေ့စဉ်စာဖတ်ခြင်းနှင့် ခိုင်မာသော ဆက်စပ်မှုရှိကြောင်း ညွှန်ပြနေပါတယ်။", tip: "Deliver calmly with clear articulation."),
        SpeakingPhrase(level: "C2", category: "Rhetoric", english: "Admittedly, the challenge is substantial; nevertheless, the rewards are transformative.", myanmar: "စိန်ခေါ်မှု ကြီးမားသည်မှာ မှန်သော်လည်း ရရှိမည့် အကျိုးကျေးဇူးမှာ ဘဝကို ပြောင်းလဲစေနိုင်ပါသည်။", tip: "Pause slightly at the semicolon for emphasis.")
    ]

    static let quizQuestions: [QuizQuestion] = [
        QuizQuestion(level: "A1", prompt: "Choose the correct verb: 'They ___ ready for class.'", choices: ["am", "is", "are", "be"], answer: 2, explanation: "With plural subject 'They', use 'are'."),
        QuizQuestion(level: "A1", prompt: "Select the right article: 'She carried ___ umbrella.'", choices: ["a", "an", "are", "two"], answer: 1, explanation: "'Umbrella' starts with a vowel sound, so use 'an'."),
        QuizQuestion(level: "A2", prompt: "Complete the routine: 'My brother ___ coffee every morning.'", choices: ["drink", "drinking", "drinks", "drank"], answer: 2, explanation: "In Present Simple, add -s for 'he/she/it'."),
        QuizQuestion(level: "A2", prompt: "Choose the Past Simple form: 'We ___ Bagan last year.'", choices: ["visit", "visited", "visiting", "visits"], answer: 1, explanation: "'Last year' indicates a finished past action, requiring 'visited'."),
        QuizQuestion(level: "B1", prompt: "Choose the Present Perfect sentence:", choices: ["I have finished Module 3.", "I finishing Module 3.", "I am finish Module 3.", "I has finished Module 3."], answer: 0, explanation: "Present Perfect uses 'have/has + past participle'."),
        QuizQuestion(level: "B1", prompt: "Which modal expresses friendly advice?", choices: ["musted", "should", "might to", "woulded"], answer: 1, explanation: "'Should' is used to give advice or recommendations."),
        QuizQuestion(level: "B2", prompt: "Complete the 1st Conditional: 'If you study daily, you ___ fast.'", choices: ["improved", "would improve", "will improve", "improving"], answer: 2, explanation: "First Conditional pairs 'If + Present Simple' with 'will + base verb'."),
        QuizQuestion(level: "B2", prompt: "Choose the best contrast linker: 'Tea is calming, ___ coffee gives an instant boost.'", choices: ["furthermore", "whereas", "therefore", "moreover"], answer: 1, explanation: "'Whereas' contrasts two clauses in one sentence."),
        QuizQuestion(level: "C1", prompt: "What does 'albeit' mean in 'a brief, albeit insightful, talk'?", choices: ["because", "although", "therefore", "unless"], answer: 1, explanation: "'Albeit' means 'although' or 'even though'."),
        QuizQuestion(level: "C2", prompt: "What does 'warrant' mean in 'The evidence warrants further review'?", choices: ["prevents", "justifies / makes necessary", "ignores", "delays"], answer: 1, explanation: "'Warrant' means to justify or call for an action.")
    ]
}
