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
        EFMLevelInfo(code: "A1", trackName: "Basic", title: "Beginner", myanmarName: "အခြေခံအဆင့် (၁)", summary: "Core foundations: Be-verbs, greetings, articles, pronouns, prepositions, and present continuous."),
        EFMLevelInfo(code: "A2", trackName: "Basic+", title: "Elementary", myanmarName: "အခြေခံအဆင့် (၂)", summary: "Daily routines, past events, comparatives, future plans, countable nouns, and directions."),
        EFMLevelInfo(code: "B1", trackName: "Intermediate", title: "Intermediate", myanmarName: "အလယ်အလတ်အဆင့် (၁)", summary: "Present perfect, modals, passive voice, relative clauses, reported speech, and workplace communication."),
        EFMLevelInfo(code: "B2", trackName: "Upper-Int", title: "Upper Intermediate", myanmarName: "အလယ်အလတ်အဆင့် (၂)", summary: "Conditionals, structured opinions, past perfect, phrasal verbs, gerunds/infinitives, and problem solving."),
        EFMLevelInfo(code: "C1", trackName: "Advanced", title: "Advanced", myanmarName: "အဆင့်မြင့်အဆင့် (၁)", summary: "Academic hedging, negative inversion, cleft sentences, participle clauses, mixed conditionals, and formal correspondence."),
        EFMLevelInfo(code: "C2", trackName: "Mastery", title: "Proficiency", myanmarName: "ကျွမ်းကျင်အဆင့် (၂)", summary: "Idiomatic precision, persuasive rhetoric, subjunctive mood, register shifting, diplomacy, and executive synthesis.")
    ]

    static let lessons: [EFMLesson] = [
        // ==========================================
        // LEVEL A1 — BASIC (6 MODULES)
        // ==========================================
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
        EFMLesson(
            id: "A1-4",
            level: "A1",
            track: "Basic",
            moduleNumber: "Module 1.4",
            title: "Possessives & Family Members",
            myanmarTitle: "ပိုင်ဆိုင်မှုပြ စကားလုံးများနှင့် မိသားစုအကြောင်း",
            durationMinutes: 12,
            description: "Talk about your family and belongings using my, your, his, her, our, their.",
            grammarFocus: "Possessive Adjectives & 's (Apostrophe S)",
            explanation: "Use possessive adjectives (my, your, his, her, its, our, their) before a noun. Add 's to a person's name to show ownership (e.g., Kyaw's phone).",
            myanmarSummary: "ပိုင်ဆိုင်မှုကို ဖော်ပြရန် my, your, his, her, our, their တို့ကို နာမ်ရှေ့တွင် ထားသုံးပြီး လူနာမည်နောက်တွင် 's ထည့်သုံးပါသည်။",
            formulas: [
                "my / your / his / her / our / their + Noun",
                "Person's + Noun (May's brother, my father's car)",
                "This is / These are + Possessive + Noun"
            ],
            examples: [
                ("This is my younger sister. Her name is Su.", "ဒါက ကျွန်တော့်ညီမလေးပါ။ သူမနာမည်က စု ဖြစ်ပါတယ်။"),
                ("Our parents live in Taunggyi.", "ကျွန်တော်တို့ရဲ့ မိဘတွေက တောင်ကြီးမှာ နေပါတယ်။"),
                ("That is Thura's laptop on the desk.", "စားပွဲပေါ်က အဲဒါ သူရရဲ့ လက်ပ်တော့ပါ။")
            ],
            words: [
                EFMWord(word: "parents", phonetic: "/ˈpeə.rənts/", meaning: "a mother and father", myanmar: "မိဘများ", example: "My parents are very supportive.", level: "A1"),
                EFMWord(word: "brother", phonetic: "/ˈbrʌð.ər/", meaning: "a male sibling", myanmar: "အစ်ကို / ညီ", example: "Her older brother works in a bank.", level: "A1"),
                EFMWord(word: "belongings", phonetic: "/bɪˈlɒŋ.ɪŋz/", meaning: "the things that a person owns", myanmar: "ကိုယ်ပိုင်ပစ္စည်းများ", example: "Please keep your belongings safe.", level: "A1")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "She loves ___ new job very much.", hint: "Belonging to 'She'", options: ["his", "her", "their"], correctIndex: 1, explanation: "For a female subject ('She'), use 'her'."),
                EFMPracticeTask(question: "We are visiting ___ grandparents this weekend.", hint: "Belonging to 'We'", options: ["our", "my", "its"], correctIndex: 0, explanation: "For 'We', the possessive adjective is 'our'.")
            ]
        ),
        EFMLesson(
            id: "A1-5",
            level: "A1",
            track: "Basic",
            moduleNumber: "Module 1.5",
            title: "Prepositions of Time & Place (In, On, At)",
            myanmarTitle: "အချိန်နှင့် နေရာပြ ဝိဘတ်များ (In, On, At)",
            durationMinutes: 14,
            description: "Use in, on, and at accurately for clock times, days, months, and locations.",
            grammarFocus: "Prepositions: at (exact), on (days/surfaces), in (months/enclosed spaces)",
            explanation: "For time: use 'at' for clock times (at 7:00 AM), 'on' for days and dates (on Monday), and 'in' for months, years, and parts of the day (in December, in the morning).",
            myanmarSummary: "တိကျသောနာရီအတွက် at၊ နေ့ရက်များအတွက် on၊ လ/နှစ် နှင့် အချိန်အပိုင်းအခြားများအတွက် in ကို အသုံးပြုပါသည်။",
            formulas: [
                "at + clock time / exact spot (at 8 PM, at the bus stop)",
                "on + day / date / surface (on Friday, on the table)",
                "in + month / year / city / room (in May, in Yangon)"
            ],
            examples: [
                ("Our English class starts at 9:00 AM.", "ကျွန်တော်တို့ရဲ့ အင်္ဂလိပ်စာသင်တန်း မနက် ၉ နာရီမှာ စပါတယ်။"),
                ("I was born in October.", "ကျွန်တော့်ကို အောက်တိုဘာလမှာ မွေးဖွားခဲ့ပါတယ်။"),
                ("Your keys are on the kitchen table.", "မင်းရဲ့ သော့တွေ မီးဖိုချောင်စားပွဲပေါ်မှာ ရှိပါတယ်။")
            ],
            words: [
                EFMWord(word: "appointment", phonetic: "/əˈpɔɪnt.mənt/", meaning: "an arrangement to meet someone at a set time", myanmar: "ချိန်းဆိုမှု", example: "I have a doctor's appointment at 3 PM.", level: "A1"),
                EFMWord(word: "weekend", phonetic: "/ˌwiːkˈend/", meaning: "Saturday and Sunday", myanmar: "ရုံးပိတ်ရက် (စနေ၊ တနင်္ဂနွေ)", example: "What do you do on the weekend?", level: "A1")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "The train leaves ___ 6:30 PM.", hint: "Specific clock time", options: ["in", "on", "at"], correctIndex: 2, explanation: "Always use 'at' with exact clock times."),
                EFMPracticeTask(question: "We have a team meeting ___ Monday morning.", hint: "Specific day of the week", options: ["in", "on", "at"], correctIndex: 1, explanation: "Use 'on' before days of the week (Monday).")
            ]
        ),
        EFMLesson(
            id: "A1-6",
            level: "A1",
            track: "Basic",
            moduleNumber: "Module 1.6",
            title: "Present Continuous (Actions Happening Now)",
            myanmarTitle: "လက်ရှိဖြစ်ပျက်နေသော အရာများ (Present Continuous)",
            durationMinutes: 14,
            description: "Describe actions happening right now using am/is/are + verb-ing.",
            grammarFocus: "Subject + am / is / are + Verb-ing",
            explanation: "Use Present Continuous for actions in progress at the moment of speaking (now, right now, at the moment).",
            myanmarSummary: "စကားပြောနေဆဲ အချိန်တွင် လုပ်ဆောင်နေသော အပြုအမူများအတွက် am/is/are + V-ing ကို အသုံးပြုပါသည်။",
            formulas: [
                "Positive: Subject + am/is/are + Verb-ing",
                "Negative: Subject + am/is/are + not + Verb-ing",
                "Question: Am/Is/Are + Subject + Verb-ing?"
            ],
            examples: [
                ("I am reading an English lesson right now.", "ကျွန်တော် အခု အင်္ဂလိပ်စာသင်ခန်းစာတစ်ခု ဖတ်နေပါတယ်။"),
                ("She is listening to audio pronunciation.", "သူမ အသံထွက်ဖိုင်ကို နားထောင်နေပါတယ်။"),
                ("They are not watching TV; they are studying.", "သူတို့ တီဗီကြည့်နေတာ မဟုတ်ပါဘူး၊ စာလေ့လာနေကြတာပါ။")
            ],
            words: [
                EFMWord(word: "currently", phonetic: "/ˈkʌr.ənt.li/", meaning: "at the present time", myanmar: "လက်ရှိအချိန်တွင်", example: "She is currently learning basic grammar.", level: "A1"),
                EFMWord(word: "practise", phonetic: "/ˈpræk.tɪs/", meaning: "to do an activity regularly to improve", myanmar: "လေ့ကျင့်သည်", example: "We are practising speaking today.", level: "A1")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "Look! It ___ outside right now.", hint: "Happening at this moment", options: ["rains", "is raining", "rained"], correctIndex: 1, explanation: "'Right now' signals Present Continuous: 'is raining'."),
                EFMPracticeTask(question: "What ___ you doing at the moment?", hint: "Question with 'you'", options: ["am", "is", "are"], correctIndex: 2, explanation: "Use 'are' with 'you' in Present Continuous.")
            ]
        ),

        // ==========================================
        // LEVEL A2 — BASIC+ / ELEMENTARY (6 MODULES)
        // ==========================================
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
        EFMLesson(
            id: "A2-3",
            level: "A2",
            track: "Basic+",
            moduleNumber: "Module 2.3",
            title: "Comparatives & Superlatives",
            myanmarTitle: "နှိုင်းယှဉ်ပြောဆိုခြင်း (Comparatives & Superlatives)",
            durationMinutes: 14,
            description: "Compare people, places, and options using -er/more and -est/most.",
            grammarFocus: "Adjective + -er than / more + Adjective than / the most + Adjective",
            explanation: "For short adjectives (1 syllable), add -er + than (faster than) and the + -est (the fastest). For longer adjectives (2+ syllables), use 'more ... than' and 'the most ...'.",
            myanmarSummary: "နှစ်ခုကို နှိုင်းယှဉ်ရာတွင် -er than / more ... than ကို သုံးပြီး အများထဲမှ အသာဆုံးကို ဖော်ပြရာတွင် the -est / the most ကို သုံးပါ။",
            formulas: [
                "Short Adj: faster than / the fastest",
                "Long Adj: more convenient than / the most convenient",
                "Irregular: good → better → best | bad → worse → worst"
            ],
            examples: [
                ("Studying every day is better than studying once a week.", "တစ်ပတ်တစ်ခါ လေ့လာတာထက် နေ့တိုင်းလေ့လာတာက ပိုကောင်းပါတယ်။"),
                ("This route is faster than the highway.", "ဒီလမ်းကြောင်းက အဝေးပြေးလမ်းထက် ပိုမြန်ပါတယ်။"),
                ("Bagan is one of the most famous places in Myanmar.", "ပုဂံဟာ မြန်မာနိုင်ငံရဲ့ အထင်ရှားဆုံး နေရာတွေထဲက တစ်ခုပါ။")
            ],
            words: [
                EFMWord(word: "convenient", phonetic: "/kənˈviː.ni.ənt/", meaning: "easy to use or suitable for your needs", myanmar: "အဆင်ပြေလွယ်ကူသော", example: "Mobile learning is very convenient.", level: "A2"),
                EFMWord(word: "compare", phonetic: "/kəmˈpeər/", meaning: "to examine differences and similarities", myanmar: "နှိုင်းယှဉ်သည်", example: "Let's compare the two prices.", level: "A2")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "Today's lesson is ___ than yesterday's.", hint: "3-syllable adjective 'interesting'", options: ["interestinger", "more interesting", "most interesting"], correctIndex: 1, explanation: "Long adjectives use 'more + adjective + than'."),
                EFMPracticeTask(question: "She is the ___ student in our class.", hint: "Superlative of 'good'", options: ["better", "goodest", "best"], correctIndex: 2, explanation: "The superlative form of 'good' is 'best'.")
            ]
        ),
        EFMLesson(
            id: "A2-4",
            level: "A2",
            track: "Basic+",
            moduleNumber: "Module 2.4",
            title: "Future Plans: Going To vs Will",
            myanmarTitle: "အနာဂတ်အစီအစဉ်များ (Going to နှင့် Will)",
            durationMinutes: 15,
            description: "Talk about planned intentions and spontaneous future decisions.",
            grammarFocus: "be going to + V1 vs will + V1",
            explanation: "Use 'am/is/are going to + verb' for plans already decided before speaking. Use 'will + verb' for quick decisions made right now, promises, or offers.",
            myanmarSummary: "ကြိုတင်စီစဉ်ထားသော အစီအစဉ်များအတွက် going to ကို သုံးပြီး လက်တလော ချက်ချင်းဆုံးဖြတ်ချက်နှင့် ကတိပေးမှုများအတွက် will ကို သုံးပါ။",
            formulas: [
                "Plan: Subject + am/is/are + going to + Verb 1",
                "Instant Decision / Promise: Subject + will ('ll) + Verb 1"
            ],
            examples: [
                ("I am going to complete Level A2 this month.", "ဒီလထဲမှာ Level A2 ကို ပြီးအောင်လုပ်ဖို့ စီစဉ်ထားပါတယ်။"),
                ("Hold on, I will help you carry those books.", "ခဏနေဦး၊ အဲဒီစာအုပ်တွေ ကူသယ်ပေးမယ်နော်။"),
                ("They are going to open a new branch next year.", "သူတို့ နောက်နှစ်မှာ ဆိုင်ခွဲအသစ်တစ်ခု ဖွင့်ကြတော့မယ်။")
            ],
            words: [
                EFMWord(word: "intention", phonetic: "/ɪnˈten.ʃən/", meaning: "something that you want and plan to do", myanmar: "ရည်ရွယ်ချက် / အစီအစဉ်", example: "My intention is to speak confidently.", level: "A2"),
                EFMWord(word: "promise", phonetic: "/ˈprɒm.ɪs/", meaning: "to tell someone that you will definitely do something", myanmar: "ကတိပေးသည်", example: "I promise I will call you tonight.", level: "A2")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "Look at those dark clouds! It ___ rain soon.", hint: "Evidence-based prediction", options: ["is going to", "will be", "rained"], correctIndex: 0, explanation: "Use 'is going to' when present evidence shows what will happen."),
                EFMPracticeTask(question: "'The phone is ringing.' — 'I ___ answer it.'", hint: "Spontaneous decision right now", options: ["am going to", "will", "was"], correctIndex: 1, explanation: "Use 'will' for decisions made at the moment of speaking.")
            ]
        ),
        EFMLesson(
            id: "A2-5",
            level: "A2",
            track: "Basic+",
            moduleNumber: "Module 2.5",
            title: "Countable & Uncountable Nouns (Much, Many, Some, Any)",
            myanmarTitle: "ရေတွက်ရ/မရ နာမ်များနှင့် အရေအတွက်ပြ စကားလုံးများ",
            durationMinutes: 14,
            description: "Use some, any, much, many, and a lot of correctly when shopping or ordering.",
            grammarFocus: "many (countable) vs much (uncountable) | some vs any",
            explanation: "Use 'many' with plural countable nouns (many books, many apples) and 'much' with uncountable nouns (much water, much time). Use 'some' in positive sentences and 'any' in questions and negatives.",
            myanmarSummary: "ရေတွက်၍ရသော အများကိန်းနာမ်အတွက် many၊ ရေတွက်၍မရသော နာမ်အတွက် much၊ အဟုတ်ဝါကျအတွက် some နှင့် အမေး/အငြင်းအတွက် any ကို သုံးပါ။",
            formulas: [
                "How many + plural countable noun (How many cups?)",
                "How much + uncountable noun (How much sugar?)",
                "Positive: some | Question/Negative: any"
            ],
            examples: [
                ("How much time do we have before the bus leaves?", "ဘတ်စ်ကားမထွက်ခင် ကျွန်တော်တို့မှာ အချိန်ဘယ်လောက်ကျန်သေးလဲ။"),
                ("There aren't any seats left in the front row.", "ရှေ့ဆုံးတန်းမှာ ထိုင်ခုံတွေ တစ်ခုံမှ မကျန်တော့ဘူး။"),
                ("Could I have some water, please?", "ကျေးဇူးပြု၍ ရေနည်းနည်းလောက် ရနိုင်မလားခင်ဗျာ။")
            ],
            words: [
                EFMWord(word: "ingredient", phonetic: "/ɪnˈɡriː.di.ənt/", meaning: "one of the foods used to make a dish", myanmar: "ပါဝင်ပစ္စည်း", example: "We bought fresh ingredients at the market.", level: "A2"),
                EFMWord(word: "receipt", phonetic: "/rɪˈsiːt/", meaning: "a piece of paper proving payment", myanmar: "ငွေရှင်းပြေစာ", example: "Would you like your receipt?", level: "A2")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "How ___ bottles of water did you buy?", hint: "'Bottles' is countable plural", options: ["much", "many", "any"], correctIndex: 1, explanation: "Use 'many' with plural countable nouns like 'bottles'."),
                EFMPracticeTask(question: "We don't have ___ milk in the fridge.", hint: "Negative sentence", options: ["some", "any", "many"], correctIndex: 1, explanation: "Use 'any' in negative sentences.")
            ]
        ),
        EFMLesson(
            id: "A2-6",
            level: "A2",
            track: "Basic+",
            moduleNumber: "Module 2.6",
            title: "Giving Directions & Navigating Cities",
            myanmarTitle: "လမ်းညွှန်မေးမြန်းခြင်းနှင့် လမ်းညွှန်ပေးခြင်း",
            durationMinutes: 13,
            description: "Ask for and give clear street directions politely.",
            grammarFocus: "Imperatives (Go straight, Turn left) & Location Prepositions",
            explanation: "Start politely with 'Excuse me, could you tell me how to get to...?' Give directions using clear action verbs: go straight ahead, turn left/right at the corner, go past the bank.",
            myanmarSummary: "ယဉ်ကျေးစွာ လမ်းမေးမြန်းခြင်းနှင့် go straight ahead, turn left/right, next to, opposite စသော လမ်းညွှန်စကားလုံးများ အသုံးပြုနည်း။",
            formulas: [
                "Excuse me, how do I get to + [Place]?",
                "Go straight ahead for two blocks.",
                "It's on your left / opposite the post office."
            ],
            examples: [
                ("Excuse me, where is the nearest pharmacy?", "တစ်ဆိတ်လောက်ခင်ဗျာ၊ အနီးဆုံး ဆေးဆိုင် ဘယ်နားမှာ ရှိပါသလဲ။"),
                ("Go straight ahead and turn right at the traffic lights.", "တည့်တည့်သွားပြီး မီးပွိုင့်ရောက်ရင် ညာဘက်ကွေ့ပါ။"),
                ("The library is right next to the city hall.", "စာကြည့်တိုက်က မြို့တော်ခန်းမရဲ့ ဘေးကပ်ရက်မှာ ရှိပါတယ်။")
            ],
            words: [
                EFMWord(word: "intersection", phonetic: "/ˌɪn.təˈsek.ʃən/", meaning: "a place where two or more roads cross", myanmar: "လမ်းဆုံ", example: "Turn left at the next intersection.", level: "A2"),
                EFMWord(word: "opposite", phonetic: "/ˈɒp.ə.zɪt/", meaning: "facing something on the other side", myanmar: "မျက်နှာချင်းဆိုင်", example: "The cafe is opposite the station.", level: "A2")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "Go ___ ahead until you see the bridge.", hint: "Without turning", options: ["straight", "corner", "between"], correctIndex: 0, explanation: "'Go straight ahead' means continue forward without turning."),
                EFMPracticeTask(question: "The bank is ___ the supermarket and the hotel.", hint: "In the middle of two places", options: ["opposite", "between", "straight"], correctIndex: 1, explanation: "'Between' indicates a position in the middle of two landmarks.")
            ]
        ),

        // ==========================================
        // LEVEL B1 — INTERMEDIATE (6 MODULES)
        // ==========================================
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
                ("She has already completed twelve modules.", "သူမက သင်ခန်းစာအပိုင်း ၁၂ ခုကို ပြီးမြောက်ထားပြီးပါပြီ။")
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
        EFMLesson(
            id: "B1-3",
            level: "B1",
            track: "Intermediate",
            moduleNumber: "Module 3.3",
            title: "Relative Clauses (Who, Which, That, Where)",
            myanmarTitle: "နာမ်ကို အထူးပြုသော ဝါကျဆက်များ (Relative Clauses)",
            durationMinutes: 16,
            description: "Combine two short sentences into one smooth, descriptive sentence.",
            grammarFocus: "who (people), which (things), that (people/things), where (places)",
            explanation: "Relative clauses add essential details about a noun without starting a new sentence. Use 'who' for people, 'which' for objects/ideas, 'that' for either, and 'where' for locations.",
            myanmarSummary: "ဝါကျတိုနှစ်ကြောင်းကို တစ်ကြောင်းတည်းဖြစ်အောင် ပေါင်းစပ်ရာတွင် လူအတွက် who၊ အရာဝတ္ထုအတွက် which/that နှင့် နေရာအတွက် where ကို သုံးပါ။",
            formulas: [
                "Person + who / that + verb (The teacher who helps us)",
                "Thing + which / that + verb (The app that teaches English)",
                "Place + where + subject + verb (The cafe where we study)"
            ],
            examples: [
                ("She is the mentor who helped me improve my speaking.", "သူမက ကျွန်တော့်ရဲ့ စကားပြောစွမ်းရည် တိုးတက်အောင် ကူညီပေးခဲ့တဲ့ ဆရာမပါ။"),
                ("This is the book which explains grammar clearly.", "ဒါက သဒ္ဒါကို ရှင်းရှင်းလင်းလင်း ရှင်းပြထားတဲ့ စာအုပ်ပါ။"),
                ("That is the library where I prepare for exams.", "အဲဒါ ကျွန်တော် စာမေးပွဲအတွက် ပြင်ဆင်လေ့ရှိတဲ့ စာကြည့်တိုက်ပါ။")
            ],
            words: [
                EFMWord(word: "mentor", phonetic: "/ˈmen.tɔːr/", meaning: "an experienced and trusted advisor", myanmar: "လမ်းညွှန်ပြသပေးသူ ဆရာ", example: "Having a good mentor speeds up learning.", level: "B1"),
                EFMWord(word: "essential", phonetic: "/ɪˈsen.ʃəl/", meaning: "completely necessary and important", myanmar: "မရှိမဖြစ် အရေးကြီးသော", example: "Listening practice is essential for fluency.", level: "B1")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "The engineer ___ designed this system is from Mandalay.", hint: "Refers to a person", options: ["which", "who", "where"], correctIndex: 1, explanation: "Use 'who' when referring to a person."),
                EFMPracticeTask(question: "This is the office ___ our team works.", hint: "Refers to a place", options: ["where", "who", "which"], correctIndex: 0, explanation: "Use 'where' for locations.")
            ]
        ),
        EFMLesson(
            id: "B1-4",
            level: "B1",
            track: "Intermediate",
            moduleNumber: "Module 3.4",
            title: "Passive Voice (Present & Past)",
            myanmarTitle: "ပြုလုပ်ခံရမှုပြ ဝါကျတည်ဆောက်ပုံ (Passive Voice)",
            durationMinutes: 16,
            description: "Focus on the action or result rather than who performed it.",
            grammarFocus: "am/is/are + V3 (Present) | was/were + V3 (Past)",
            explanation: "Use the Passive Voice when the action itself is more important than the person doing it, or when the doer is unknown (e.g., 'English is spoken worldwide').",
            myanmarSummary: "ပြုလုပ်သူထက် လုပ်ဆောင်ခံရသည့် ရလဒ်ကို အဓိကထား ပြောလိုသည့်အခါ be (am/is/are/was/were) + Verb 3 ကို အသုံးပြုပါသည်။",
            formulas: [
                "Present Passive: Object + am/is/are + Verb 3",
                "Past Passive: Object + was/were + Verb 3",
                "Optional agent: ... + by + [Person/Organization]"
            ],
            examples: [
                ("English is used in international business every day.", "နိုင်ငံတကာ စီးပွားရေးလုပ်ငန်းတွေမှာ အင်္ဂလိပ်စာကို နေ့စဉ် အသုံးပြုကြပါတယ်။"),
                ("The ancient temples of Bagan were built centuries ago.", "ပုဂံရှေးဟောင်းစေတီပုထိုးများကို လွန်ခဲ့သော ရာစုနှစ်များစွာက တည်ဆောက်ခဲ့ကြပါသည်။"),
                ("All progress data is saved automatically on your device.", "သင်ယူမှုမှတ်တမ်းအားလုံးကို သင့်ဖုန်းထဲတွင် အလိုအလျောက် သိမ်းဆည်းပေးထားပါသည်။")
            ],
            words: [
                EFMWord(word: "international", phonetic: "/ˌɪn.təˈnæʃ.ən.əl/", meaning: "involving two or more countries", myanmar: "နိုင်ငံတကာဆိုင်ရာ", example: "She works for an international organization.", level: "B1"),
                EFMWord(word: "automatically", phonetic: "/ˌɔː.təˈmæt.ɪ.kəl.i/", meaning: "without manual control or action", myanmar: "အလိုအလျောက်", example: "Your score is calculated automatically.", level: "B1")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "Coffee ___ grown in the hills of Shan State.", hint: "Present Passive singular", options: ["is", "are", "were"], correctIndex: 0, explanation: "'Coffee' is uncountable/singular, so use 'is grown'."),
                EFMPracticeTask(question: "This bridge ___ built in 2018.", hint: "Past Passive singular", options: ["is", "was", "were"], correctIndex: 1, explanation: "For a singular past event ('in 2018'), use 'was built'.")
            ]
        ),
        EFMLesson(
            id: "B1-5",
            level: "B1",
            track: "Intermediate",
            moduleNumber: "Module 3.5",
            title: "Reported Speech (Statements & Requests)",
            myanmarTitle: "တစ်ဆင့်ပြန်လည်ပြောဆိုခြင်း (Reported Speech)",
            durationMinutes: 17,
            description: "Report what someone else said accurately using tense backshift.",
            grammarFocus: "said (that) / told + object + (that) + Past Tense",
            explanation: "When reporting someone's words later, move the verb one step back into the past: present simple → past simple, will → would, can → could.",
            myanmarSummary: "သူတစ်ပါးပြောခဲ့သော စကားကို ပြန်လည်ပြောပြသည့်အခါ ကြိယာကာလကို အတိတ်တစ်ဆင့် နောက်ဆုတ်၍ (am/is → was, will → would) ပြောဆိုပါသည်။",
            formulas: [
                "He said (that) he was busy. ('I am busy.')",
                "She told me (that) she would call later. ('I will call later.')",
                "Request: He asked me to + Verb 1"
            ],
            examples: [
                ("The teacher said that practice makes progress.", "လေ့ကျင့်မှုက တိုးတက်မှုကို ဖြစ်စေတယ်လို့ ဆရာမက ပြောခဲ့ပါတယ်။"),
                ("Kyaw told me that he had finished the assignment.", "ကျော်က သူ အိမ်စာပြီးသွားပြီလို့ ကျွန်တော့်ကို ပြောခဲ့ပါတယ်။"),
                ("She asked me to send the file before noon.", "မွန်းတည့်မတိုင်ခင် ဖိုင်ပို့ပေးဖို့ သူမ ကျွန်တော့်ကို မှာခဲ့ပါတယ်။")
            ],
            words: [
                EFMWord(word: "mention", phonetic: "/ˈmen.ʃən/", meaning: "to speak about something briefly", myanmar: "ထည့်သွင်းပြောဆိုသည်", example: "He mentioned that the meeting moved to 4 PM.", level: "B1"),
                EFMWord(word: "confirm", phonetic: "/kənˈfɜːm/", meaning: "to state or show that something is definitely true", myanmar: "အတည်ပြုသည်", example: "Please confirm that you received the message.", level: "B1")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "Direct: 'I will join the class.' → Reported: She said she ___ join the class.", hint: "'will' shifts back to past", options: ["will", "would", "can"], correctIndex: 1, explanation: "In reported speech, 'will' shifts back to 'would'."),
                EFMPracticeTask(question: "Which verb requires a person object right after it?", hint: "___ me that...", options: ["said", "told", "spoke"], correctIndex: 1, explanation: "Use 'told + person' (e.g., 'told me'), whereas 'said' does not take a direct personal object.")
            ]
        ),
        EFMLesson(
            id: "B1-6",
            level: "B1",
            track: "Intermediate",
            moduleNumber: "Module 3.6",
            title: "Workplace & Professional Communication",
            myanmarTitle: "လုပ်ငန်းခွင်သုံး အင်္ဂလိပ်စကားပြောနှင့် အီးမေးလ်",
            durationMinutes: 16,
            description: "Make polite requests, schedule meetings, and collaborate at work.",
            grammarFocus: "Polite Requests (Could you possibly... / Would you mind...)",
            explanation: "In professional settings, indirect questions sound much more polite and collaborative than direct commands.",
            myanmarSummary: "ရုံးလုပ်ငန်းခွင်နှင့် အစည်းအဝေးများတွင် ယဉ်ကျေးသိမ်မွေ့စွာ အကူအညီတောင်းခံခြင်းနှင့် ညှိနှိုင်းဆွေးနွေးခြင်း ပုံစံများ။",
            formulas: [
                "Could you please + Verb 1...?",
                "Would you mind + Verb-ing...?",
                "I'd like to follow up on..."
            ],
            examples: [
                ("Could you please share the updated schedule with the team?", "အချိန်ဇယားအသစ်ကို အဖွဲ့သားတွေဆီ မျှဝေပေးနိုင်မလားခင်ဗျာ။"),
                ("Would you mind reviewing this draft when you have a moment?", "အချိန်ရတဲ့အခါ ဒီမူကြမ်းလေးကို တစ်ချက်စစ်ဆေးပေးနိုင်မလား။"),
                ("Thank you for your prompt response and support.", "အမြန်ဆုံး ပြန်ကြားပေးမှုနဲ့ ကူညီပေးမှုအတွက် ကျေးဇူးတင်ပါတယ်။")
            ],
            words: [
                EFMWord(word: "collaborate", phonetic: "/kəˈlæb.ə.reɪt/", meaning: "to work together with others on a project", myanmar: "ပူးပေါင်းဆောင်ရွက်သည်", example: "Our teams collaborate across three cities.", level: "B1"),
                EFMWord(word: "prompt", phonetic: "/prɒmpt/", meaning: "done quickly and without delay", myanmar: "မြန်ဆန်တိကျသော", example: "We appreciate your prompt reply.", level: "B1")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "Would you mind ___ the window?", hint: "After 'Would you mind', use -ing", options: ["open", "opening", "to open"], correctIndex: 1, explanation: "'Would you mind' is followed by a gerund (verb-ing)."),
                EFMPracticeTask(question: "Which request is most polite in a workplace email?", hint: "Indirect modal request", options: ["Send me the report now.", "Could you please send me the report?", "You must give report."], correctIndex: 1, explanation: "'Could you please...' is polite and professional.")
            ]
        ),

        // ==========================================
        // LEVEL B2 — UPPER INTERMEDIATE (6 MODULES)
        // ==========================================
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
        EFMLesson(
            id: "B2-3",
            level: "B2",
            track: "Upper-Int",
            moduleNumber: "Module 4.3",
            title: "Past Perfect & Narrative Timeline",
            myanmarTitle: "အတိတ်ဖြစ်ရပ်နှစ်ခု၏ အစီအစဉ် (Past Perfect)",
            durationMinutes: 17,
            description: "Clarify which past action happened earlier using had + past participle.",
            grammarFocus: "had + Verb 3 (before / by the time / after)",
            explanation: "When telling a story about two past events, use Past Perfect (had + V3) for the action that occurred first, and Past Simple (V2) for the later action.",
            myanmarSummary: "အတိတ်တွင် ဖြစ်ပျက်ခဲ့သော အကြောင်းအရာနှစ်ခုအနက် ပိုစော၍ ဖြစ်ပျက်ခဲ့သော အရာကို had + Verb 3 (Past Perfect) ဖြင့် ဖော်ပြပါသည်။",
            formulas: [
                "By the time + Past Simple, Subject + had + Verb 3",
                "Subject + Past Simple + because + Subject + had + Verb 3"
            ],
            examples: [
                ("By the time I arrived at the station, the train had already departed.", "ကျွန်တော် ဘူတာရုံရောက်တဲ့အချိန်မှာ ရထားက ထွက်သွားနှင့်ပြီးပြီ။"),
                ("She passed the interview easily because she had prepared thoroughly.", "သူမ သေချာကြိုတင်ပြင်ဆင်ထားခဲ့တာကြောင့် အင်တာဗျူးကို အလွယ်တကူ အောင်မြင်ခဲ့ပါတယ်။")
            ],
            words: [
                EFMWord(word: "thoroughly", phonetic: "/ˈθʌr.ə.li/", meaning: "completely and with great attention to detail", myanmar: "သေချာစေ့စပ်စွာ", example: "Review the contract thoroughly before signing.", level: "B2"),
                EFMWord(word: "depart", phonetic: "/dɪˈpɑːt/", meaning: "to leave, especially to start a journey", myanmar: "ထွက်ခွာသည်", example: "The flight departs at 7:45 AM.", level: "B2")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "When we reached the cinema, the film ___ already started.", hint: "Earlier past action", options: ["has", "had", "was"], correctIndex: 1, explanation: "Use 'had + past participle' for the earlier of two past events."),
                EFMPracticeTask(question: "He was confident because he ___ practised every day.", hint: "Past Perfect", options: ["had", "have", "is"], correctIndex: 0, explanation: "Past Perfect uses 'had' for all subjects.")
            ]
        ),
        EFMLesson(
            id: "B2-4",
            level: "B2",
            track: "Upper-Int",
            moduleNumber: "Module 4.4",
            title: "High-Frequency Phrasal Verbs",
            myanmarTitle: "နေ့စဉ်နှင့် လုပ်ငန်းခွင်သုံး Phrasal Verbs များ",
            durationMinutes: 16,
            description: "Master essential verb + particle combinations used by native speakers.",
            grammarFocus: "carry out, figure out, bring up, put off, look into",
            explanation: "Phrasal verbs combine a verb with a preposition or adverb to create a new meaning (e.g., 'put off' means postpone; 'figure out' means solve or understand).",
            myanmarSummary: "ကြိယာနှင့် ဝိဘတ်တွဲစပ်ပြီး အဓိပ္ပာယ်အသစ်ထွက်သော Phrasal Verbs များကို သဘာဝကျကျ အသုံးပြုနည်း။",
            formulas: [
                "figure out = solve / understand",
                "put off = postpone / delay",
                "carry out = execute / complete a task",
                "look into = investigate"
            ],
            examples: [
                ("We need to figure out a practical solution before tomorrow.", "မနက်ဖြန်မတိုင်ခင် လက်တွေ့ကျတဲ့ အဖြေတစ်ခု ရှာထုတ်ဖို့ လိုပါတယ်။"),
                ("Let's not put off our study session until the last minute.", "ကျွန်တော်တို့ရဲ့ စာလေ့လာချိန်ကို နောက်ဆုံးမိနစ်အထိ အချိန်မဆွဲကြပါနဲ့။"),
                ("The manager promised to look into the customer's feedback.", "မန်နေဂျာက ဖောက်သည်ရဲ့ အကြံပြုချက်ကို သေချာစိစစ်ပေးမယ်လို့ ကတိပေးခဲ့ပါတယ်။")
            ],
            words: [
                EFMWord(word: "postpone", phonetic: "/pəʊstˈpəʊn/", meaning: "to delay an event to a later time", myanmar: "ရွှေ့ဆိုင်းသည်", example: "They decided to postpone the outdoor event.", level: "B2"),
                EFMWord(word: "investigate", phonetic: "/ɪnˈves.tɪ.ɡeɪt/", meaning: "to examine a problem or situation carefully", myanmar: "စုံစမ်းစစ်ဆေးသည်", example: "Engineers are investigating the issue.", level: "B2")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "Which phrasal verb means 'to solve or understand'?", hint: "___ out", options: ["put off", "figure out", "give away"], correctIndex: 1, explanation: "'Figure out' means to find the answer or understand something."),
                EFMPracticeTask(question: "Because of the storm, they had to ___ the match.", hint: "Postpone", options: ["put off", "carry out", "take after"], correctIndex: 0, explanation: "'Put off' means to postpone or delay.")
            ]
        ),
        EFMLesson(
            id: "B2-5",
            level: "B2",
            track: "Upper-Int",
            moduleNumber: "Module 4.5",
            title: "Gerunds vs Infinitives (-ing vs to + Verb)",
            myanmarTitle: "Gerund (-ing) နှင့် Infinitive (to + V1) အသုံးအနှုန်း",
            durationMinutes: 17,
            description: "Know which verbs take -ing forms and which take to + base verb.",
            grammarFocus: "enjoy/avoid/suggest + V-ing vs decide/plan/afford + to V1",
            explanation: "Some verbs are always followed by a gerund (-ing), such as enjoy, avoid, consider, and suggest. Others require an infinitive (to + verb), such as decide, hope, manage, and afford.",
            myanmarSummary: "enjoy, avoid, suggest တို့နောက်တွင် V-ing လိုက်ပြီး decide, plan, hope, manage တို့နောက်တွင် to + V1 လိုက်ရပါသည်။",
            formulas: [
                "Verb + V-ing: enjoy, avoid, consider, recommend, finish",
                "Verb + to + V1: decide, plan, expect, manage, refuse",
                "Preposition + V-ing: interested in learning, good at speaking"
            ],
            examples: [
                ("I really enjoy listening to English podcasts during my commute.", "ခရီးသွားနေတုန်း အင်္ဂလိပ် ပေါ့ဒ်ကတ်စ်တွေ နားထောင်ရတာကို ကျွန်တော် တကယ်နှစ်သက်ပါတယ်။"),
                ("She decided to enroll in the advanced speaking course.", "သူမ အဆင့်မြင့် စကားပြောသင်တန်း တက်ရောက်ဖို့ ဆုံးဖြတ်ခဲ့ပါတယ်။"),
                ("He is interested in improving his presentation skills.", "သူက သူ့ရဲ့ တင်ပြပြောဆိုမှု စွမ်းရည်ကို မြှင့်တင်ဖို့ စိတ်ဝင်စားနေပါတယ်။")
            ],
            words: [
                EFMWord(word: "commute", phonetic: "/kəˈmjuːt/", meaning: "regular travel between home and work", myanmar: "နေ့စဉ် အလုပ်သွားအလုပ်ပြန် ခရီး", example: "My daily commute takes thirty minutes.", level: "B2"),
                EFMWord(word: "enroll", phonetic: "/ɪnˈrəʊl/", meaning: "to officially join a course or school", myanmar: "သင်တန်းအပ်နှံသည်", example: "Over 500 students enrolled this term.", level: "B2")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "She avoided ___ mistakes by proofreading her essay.", hint: "'Avoid' takes a gerund", options: ["make", "making", "to make"], correctIndex: 1, explanation: "The verb 'avoid' is followed by a gerund (-ing)."),
                EFMPracticeTask(question: "They managed ___ the project ahead of schedule.", hint: "'Manage' takes an infinitive", options: ["finishing", "finish", "to finish"], correctIndex: 2, explanation: "'Manage' is followed by 'to + base verb'.")
            ]
        ),
        EFMLesson(
            id: "B2-6",
            level: "B2",
            track: "Upper-Int",
            moduleNumber: "Module 4.6",
            title: "Third Conditional (Reflecting on the Past)",
            myanmarTitle: "အတိတ်ကို ပြန်လည်သုံးသပ်ခြင်း (Third Conditional)",
            durationMinutes: 18,
            description: "Express past regrets and alternate outcomes using If + had + V3, would have + V3.",
            grammarFocus: "If + Past Perfect, would have + Verb 3",
            explanation: "Use the Third Conditional to imagine a different past result that did not actually happen.",
            myanmarSummary: "အတိတ်တွင် ဖြစ်ပျက်ခဲ့ပြီးသော အရာတစ်ခုကို အကယ်၍သာ တစ်မျိုးဖြစ်ခဲ့ရင် ဘာဖြစ်သွားနိုင်တယ်ဆိုပြီး ပြန်လည်သုံးသပ်ရာတွင် သုံးပါသည်။",
            formulas: [
                "If + had + Verb 3, would have + Verb 3",
                "Could have / Might have + Verb 3 (for past possibility)"
            ],
            examples: [
                ("If I had started learning earlier, I would have reached C1 by now.", "ကျွန်တော်သာ စောစောစီးစီး စလေ့လာခဲ့မယ်ဆိုရင် အခုချိန် C1 အဆင့် ရောက်နေလောက်ပြီ။"),
                ("We wouldn't have missed the flight if we had left ten minutes earlier.", "ဆယ်မိနစ်လောက် စောထွက်ခဲ့မယ်ဆိုရင် လေယာဉ်လွတ်သွားမှာ မဟုတ်ပါဘူး။")
            ],
            words: [
                EFMWord(word: "regret", phonetic: "/rɪˈɡret/", meaning: "a feeling of sadness about a past mistake", myanmar: "နောင်တရသည်", example: "I regret not taking notes during the lecture.", level: "B2"),
                EFMWord(word: "alternate", phonetic: "/ˈɔːl.tə.nət/", meaning: "different; serving as another choice", myanmar: "အခြားရွေးချယ်စရာဖြစ်သော", example: "We explored an alternate scenario.", level: "B2")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "If she had studied harder, she ___ passed the exam.", hint: "Third Conditional result clause", options: ["will have", "would have", "had"], correctIndex: 1, explanation: "Third Conditional pairs 'If + had + V3' with 'would have + V3'."),
                EFMPracticeTask(question: "Third Conditional describes situations in the ___.", hint: "Time reference", options: ["future", "present", "unreal past"], correctIndex: 2, explanation: "It expresses hypothetical, unreal past scenarios.")
            ]
        ),

        // ==========================================
        // LEVEL C1 — ADVANCED (6 MODULES)
        // ==========================================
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
        EFMLesson(
            id: "C1-3",
            level: "C1",
            track: "Advanced",
            moduleNumber: "Module 5.3",
            title: "Cleft Sentences for Strategic Emphasis",
            myanmarTitle: "အလေးအနက်ထား ဖော်ပြသော ဝါကျပုံစံများ (Cleft Sentences)",
            durationMinutes: 18,
            description: "Highlight key information using What-clauses and It-cleft structures.",
            grammarFocus: "What + Subject + Verb + is/was... | It is/was + Focus + that/who...",
            explanation: "Cleft sentences divide a single message into two clauses so the listener focuses immediately on the most important element.",
            myanmarSummary: "ဝါကျတစ်ကြောင်းထဲမှ အဓိကအရေးကြီးဆုံး အချက်ကို စာဖတ်သူ/နားထောင်သူ အာရုံစိုက်မိစေရန် What... is နှင့် It is... that ပုံစံများဖြင့် ရေးသားနည်း။",
            formulas: [
                "What matters most is + [Key Point]",
                "It was + [Person/Factor] + that/who + [Action]"
            ],
            examples: [
                ("What sets exceptional communicators apart is active listening.", "ထူးချွန်သော စကားပြောကောင်းသူများကို ကွဲပြားစေသည့်အရာမှာ ဂရုတစိုက် နားထောင်တတ်ခြင်း ဖြစ်သည်။"),
                ("It was disciplined daily review that transformed her vocabulary.", "သူမ၏ ဝေါဟာရကြွယ်ဝမှုကို ပြောင်းလဲပေးခဲ့သည်မှာ စည်းကမ်းရှိသော နေ့စဉ်ပြန်လည်လေ့ကျင့်မှုပင် ဖြစ်သည်။")
            ],
            words: [
                EFMWord(word: "exceptional", phonetic: "/ɪkˈsep.ʃən.əl/", meaning: "unusually good; outstanding", myanmar: "ထူးချွန်ပြောင်မြောက်သော", example: "He demonstrated exceptional leadership.", level: "C1"),
                EFMWord(word: "transform", phonetic: "/trænsˈfɔːm/", meaning: "to change completely in form or character", myanmar: "အသွင်ပြောင်းလဲစေသည်", example: "Consistent habits can transform your career.", level: "C1")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "___ we need right now is a clear action plan.", hint: "What-cleft structure", options: ["That", "What", "Which"], correctIndex: 1, explanation: "'What we need right now is...' emphasizes 'a clear action plan'."),
                EFMPracticeTask(question: "It was his persistence ___ ultimately led to success.", hint: "It-cleft connector", options: ["what", "that", "where"], correctIndex: 1, explanation: "It-cleft sentences use 'that' (or 'who' for people).")
            ]
        ),
        EFMLesson(
            id: "C1-4",
            level: "C1",
            track: "Advanced",
            moduleNumber: "Module 5.4",
            title: "Participle Clauses for Concise Style",
            myanmarTitle: "ကျစ်လျစ်သိပ်သည်းသော Participle Clauses အရေးအသား",
            durationMinutes: 19,
            description: "Make written and spoken English more concise using -ing and -ed clauses.",
            grammarFocus: "Having + V3 (Sequence) | V-ing (Simultaneous/Cause) | V3 (Passive)",
            explanation: "Participle clauses allow advanced speakers to express cause, time, or sequence without repeating subjects and conjunctions.",
            myanmarSummary: "စကားလုံးဖောင်းပွမှု မရှိဘဲ အကြောင်းအကျိုးနှင့် အချိန်အစီအစဉ်ကို ကျစ်လျစ်စွာ ဖော်ပြရန် Participle Clauses (-ing / Having + V3) ကို သုံးပါ။",
            formulas: [
                "Having completed X, Subject + Past Simple",
                "Realizing X, Subject + Verb",
                "Designed for Y, the system..."
            ],
            examples: [
                ("Having mastered the fundamentals, learners can tackle complex texts.", "အခြေခံများကို ကျွမ်းကျင်ပိုင်နိုင်ပြီးနောက် သင်ယူသူများသည် ရှုပ်ထွေးသော စာပေများကို ကိုင်တွယ်နိုင်ပါသည်။"),
                ("Built for offline reliability, EFM functions seamlessly anywhere.", "အင်တာနက်မလိုဘဲ စိတ်ချစွာသုံးနိုင်ရန် တည်ဆောက်ထားသောကြောင့် EFM သည် မည်သည့်နေရာတွင်မဆို ချောမွေ့စွာ အလုပ်လုပ်ပါသည်။")
            ],
            words: [
                EFMWord(word: "concise", phonetic: "/kənˈsaɪs/", meaning: "short and clear, expressing what needs to be said without unnecessary words", myanmar: "ကျစ်လျစ်တိကျသော", example: "Keep your executive summary concise.", level: "C1"),
                EFMWord(word: "seamlessly", phonetic: "/ˈsiːm.ləs.li/", meaning: "smoothly and without interruptions", myanmar: "ချောမွေ့ပြေပြစ်စွာ", example: "The modules integrate seamlessly.", level: "C1")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "___ finished the report early, she reviewed all figures.", hint: "Completed prior action", options: ["Have", "Having", "Had"], correctIndex: 1, explanation: "'Having + past participle' shows an action completed before the main clause."),
                EFMPracticeTask(question: "___ in plain language, the guide is easy to follow.", hint: "Passive participle clause", options: ["Writing", "Written", "Wrote"], correctIndex: 1, explanation: "Use the past participle ('Written') for a passive meaning.")
            ]
        ),
        EFMLesson(
            id: "C1-5",
            level: "C1",
            track: "Advanced",
            moduleNumber: "Module 5.5",
            title: "Mixed Conditionals (Past Cause → Present Result)",
            myanmarTitle: "အတိတ်နှင့် ပစ္စုပ္ပန် ဆက်စပ်သော Mixed Conditionals",
            durationMinutes: 19,
            description: "Connect an unreal past condition to a present consequence.",
            grammarFocus: "If + had + Verb 3, would + Base Verb (now)",
            explanation: "Use a Mixed Conditional when a past decision or event continues to shape the present situation.",
            myanmarSummary: "အတိတ်က လုပ်ဆောင်ချက်တစ်ခုကြောင့် ယခုလက်ရှိ ပစ္စုပ္ပန်အခြေအနေ ပြောင်းလဲသွားနိုင်ပုံကို ဖော်ပြရန် Mixed Conditional ကို အသုံးပြုပါသည်။",
            formulas: [
                "If + had + Verb 3 (past), Subject + would + Verb 1 (now)"
            ],
            examples: [
                ("If I had accepted that overseas offer, I would be living in Tokyo now.", "အဲဒီနိုင်ငံခြားအလုပ်ကမ်းလှမ်းမှုကိုသာ လက်ခံခဲ့မယ်ဆိုရင် အခုဆို ကျွန်တော် တိုကျိုမှာ နေနေရလောက်ပြီ။"),
                ("She wouldn't feel so nervous today if she had rehearsed her speech.", "သူမသာ မိန့်ခွန်းကို ကြိုတင်လေ့ကျင့်ထားခဲ့မယ်ဆိုရင် ဒီနေ့ ဒီလောက် စိတ်လှုပ်ရှားနေမှာ မဟုတ်ပါဘူး။")
            ],
            words: [
                EFMWord(word: "consequence", phonetic: "/ˈkɒn.sɪ.kwəns/", meaning: "a result or effect of an action or condition", myanmar: "အကျိုးဆက်", example: "Every choice carries a long-term consequence.", level: "C1"),
                EFMWord(word: "rehearse", phonetic: "/rɪˈhɜːs/", meaning: "to practise a speech or performance beforehand", myanmar: "ကြိုတင်လေ့ကျင့်သည်", example: "Always rehearse key points before a presentation.", level: "C1")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "If he had saved his work, he ___ rewriting it now.", hint: "Present result of past action", options: ["wouldn't be", "wouldn't have been", "isn't"], correctIndex: 0, explanation: "The word 'now' shows a present consequence: 'wouldn't be'."),
                EFMPracticeTask(question: "In 'If + had + V3, would + V1', the if-clause refers to the ___.", hint: "Time of condition", options: ["past", "present", "future"], correctIndex: 0, explanation: "'Had + V3' refers to an unreal past condition.")
            ]
        ),
        EFMLesson(
            id: "C1-6",
            level: "C1",
            track: "Advanced",
            moduleNumber: "Module 5.6",
            title: "Analytical Presentations & Data Commentary",
            myanmarTitle: "အချက်အလက်သုံးသပ် တင်ပြခြင်း (Data Commentary)",
            durationMinutes: 18,
            description: "Describe trends, projections, and strategic takeaways clearly.",
            grammarFocus: "Trend Verbs & Adverbs (surge, plateau, marginally, substantially)",
            explanation: "In business and academic briefings, combine precise trend verbs with degree adverbs to explain charts and performance metrics accurately.",
            myanmarSummary: "အစည်းအဝေးများနှင့် အစီရင်ခံစာများတွင် တိုးတက်မှုနှုန်း၊ ကျဆင်းမှုနှုန်းနှင့် အချက်အလက်ဇယားများကို ကျွမ်းကျင်စွာ ရှင်းလင်းတင်ပြနည်း။",
            formulas: [
                "Enrollment rose substantially by 35% over two quarters.",
                "Performance remained steady before surging in Q4."
            ],
            examples: [
                ("User retention improved substantially following the curriculum redesign.", "သင်ရိုးညွှန်းတမ်း ပြန်လည်ပြင်ဆင်ပြီးနောက် သုံးစွဲသူ ဆက်လက်လေ့လာမှုနှုန်း သိသိသာသာ တိုးတက်လာခဲ့ပါသည်။"),
                ("While initial growth was modest, engagement surged in the second half of the year.", "ကနဦး တိုးတက်မှု အသင့်အတင့်သာ ရှိခဲ့သော်လည်း နှစ်ဝက်နောက်ပိုင်းတွင် ပါဝင်လေ့လာမှု အရှိန်အဟုန်ဖြင့် မြင့်တက်လာခဲ့ပါသည်။")
            ],
            words: [
                EFMWord(word: "substantially", phonetic: "/səbˈstæn.ʃəl.i/", meaning: "to a great or significant extent", myanmar: "သိသိသာသာ / များစွာ", example: "Productivity increased substantially.", level: "C1"),
                EFMWord(word: "surge", phonetic: "/sɜːdʒ/", meaning: "to increase suddenly and powerfully", myanmar: "အရှိန်အဟုန်ဖြင့် မြင့်တက်သည်", example: "Demand surged after the product launch.", level: "C1")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "Which verb means 'to increase suddenly and strongly'?", hint: "Rapid upward movement", options: ["plateau", "surge", "dwindle"], correctIndex: 1, explanation: "'Surge' means to rise quickly and strongly."),
                EFMPracticeTask(question: "Which adverb indicates a large, significant change?", hint: "Opposite of 'slightly'", options: ["marginally", "barely", "substantially"], correctIndex: 2, explanation: "'Substantially' means to a large or important degree.")
            ]
        ),

        // ==========================================
        // LEVEL C2 — MASTERY / PROFICIENCY (6 MODULES)
        // ==========================================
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
        ),
        EFMLesson(
            id: "C2-3",
            level: "C2",
            track: "Mastery",
            moduleNumber: "Module 6.3",
            title: "Mandative Subjunctive & Formal Governance",
            myanmarTitle: "အဆင့်မြင့် Subjunctive သဒ္ဒါနှင့် မူဝါဒဆိုင်ရာ အသုံးအနှုန်း",
            durationMinutes: 20,
            description: "Use the base subjunctive after verbs of recommendation, urgency, and policy.",
            grammarFocus: "insist / recommend / stipulate + that + Subject + Base Verb",
            explanation: "In formal legal, academic, and governance writing, verbs like 'stipulate', 'mandate', and 'recommend' are followed by 'that + subject + bare infinitive' (without -s or past tense).",
            myanmarSummary: "တရားဝင် စည်းမျဉ်းစည်းကမ်းနှင့် မူဝါဒဆိုင်ရာ ရေးသားမှုများတွင် recommend, stipulate, essential စသည်တို့နောက်၌ Base Verb (Subjunctive) ထားသုံးနည်း။",
            formulas: [
                "The board stipulated that every candidate submit a portfolio.",
                "It is imperative that all protocols be followed strictly."
            ],
            examples: [
                ("The committee recommended that the proposal be adopted without delay.", "အဆိုပြုချက်ကို နှောင့်နှေးမှုမရှိဘဲ အတည်ပြုကျင့်သုံးရန် ကော်မတီက အကြံပြုခဲ့ပါသည်။"),
                ("Regulations stipulate that each applicant provide verified credentials.", "လျှောက်ထားသူတိုင်း ခိုင်လုံသော အထောက်အထားများ တင်ပြရမည်ဟု စည်းမျဉ်းများတွင် ပြဋ္ဌာန်းထားပါသည်။")
            ],
            words: [
                EFMWord(word: "stipulate", phonetic: "/ˈstɪp.jə.leɪt/", meaning: "to state clearly and definitely that something must be done", myanmar: "စည်းကမ်းသတ်မှတ် ပြဋ္ဌာန်းသည်", example: "The agreement stipulates a 30-day notice period.", level: "C2"),
                EFMWord(word: "imperative", phonetic: "/ɪmˈper.ə.tɪv/", meaning: "extremely important or urgent", myanmar: "မဖြစ်မနေ အရေးကြီးသော", example: "It is imperative that we maintain accuracy.", level: "C2")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "The director insisted that he ___ present at the briefing.", hint: "Mandative subjunctive uses base 'be'", options: ["is", "was", "be"], correctIndex: 2, explanation: "The mandative subjunctive uses the base form 'be' regardless of subject or tense."),
                EFMPracticeTask(question: "It is vital that every member ___ the updated guidelines.", hint: "No -s in subjunctive", options: ["reads", "read", "reading"], correctIndex: 1, explanation: "Subjunctive mood takes the bare infinitive 'read'.")
            ]
        ),
        EFMLesson(
            id: "C2-4",
            level: "C2",
            track: "Mastery",
            moduleNumber: "Module 6.4",
            title: "Diplomatic Framing & Conflict Resolution",
            myanmarTitle: "သံတမန်ဆန်သော ညှိနှိုင်းပြောဆိုခြင်းနှင့် ပဋိပက္ခဖြေရှင်းခြင်း",
            durationMinutes: 20,
            description: "Deliver constructive critique and navigate high-stakes negotiations tactfully.",
            grammarFocus: "Softeners, Strategic Past Continuous & Reframing",
            explanation: "Tactful speakers replace blunt disagreement with collaborative reframing—acknowledging intent while steering toward mutually beneficial solutions.",
            myanmarSummary: "အရေးကြီးသော ညှိနှိုင်းဆွေးနွေးပွဲများတွင် တစ်ဖက်သား စိတ်အနှောင့်အယှက် မဖြစ်စေဘဲ ကျိုးကြောင်းဆီလျော်စွာ ထောက်ပြညှိနှိုင်းနည်း။",
            formulas: [
                "While I appreciate your perspective, we might want to reconsider...",
                "I was wondering whether we could explore a middle ground..."
            ],
            examples: [
                ("While your timeline is ambitious, we might want to build in a buffer for quality assurance.", "သင့်ရဲ့ အချိန်ဇယားက အားတက်စရာကောင်းပေမယ့် အရည်အသွေးစစ်ဆေးဖို့ အချိန်ပိုလေး ထည့်သွင်းစဉ်းစားသင့်ပါတယ်။"),
                ("Perhaps we could reframe the issue around shared long-term objectives.", "ရေရှည်ဘုံရည်မှန်းချက်တွေကို အခြေခံပြီး ဒီကိစ္စကို ပြန်လည်ရှုမြင်ညှိနှိုင်းကြည့်ရင် ကောင်းမလား။")
            ],
            words: [
                EFMWord(word: "tactful", phonetic: "/ˈtækt.fəl/", meaning: "careful not to say or do anything that could upset someone", myanmar: "ပါးနပ်လိမ္မာသော / ယဉ်ကျေးသိမ်မွေ့သော", example: "She gave a tactful response to a difficult question.", level: "C2"),
                EFMWord(word: "consensus", phonetic: "/kənˈsen.səs/", meaning: "a generally accepted opinion or decision among a group", myanmar: "အများသဘောတူညီချက်", example: "The team reached a consensus after two hours.", level: "C2")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "Which phrasing is most diplomatic when disagreeing in a negotiation?", hint: "Acknowledge + soften", options: ["That idea won't work at all.", "While I see the merit in that, we might consider...", "You are overlooking the obvious."], correctIndex: 1, explanation: "Acknowledging merit before proposing an alternative maintains rapport."),
                EFMPracticeTask(question: "What does 'consensus' mean?", hint: "Group agreement", options: ["A heated argument", "General agreement among a group", "A legal penalty"], correctIndex: 1, explanation: "'Consensus' refers to collective agreement.")
            ]
        ),
        EFMLesson(
            id: "C2-5",
            level: "C2",
            track: "Mastery",
            moduleNumber: "Module 6.5",
            title: "Stylistic Register & Lexical Precision",
            myanmarTitle: "စကားလုံးရွေးချယ်မှု တိကျနက်နဲခြင်း (Lexical Precision)",
            durationMinutes: 20,
            description: "Distinguish near-synonyms and calibrate tone across academic, executive, and literary styles.",
            grammarFocus: "Connotation, Collocation & Nominalization",
            explanation: "Near-synonyms rarely share identical connotations. Choosing 'meticulous' over 'picky', or 'pragmatic' over 'cold', signals native-like mastery of register.",
            myanmarSummary: "အဓိပ္ပာယ်ဆင်တူယိုးမှား စကားလုံးများ၏ အနုစိတ်ကွဲပြားချက်ကို နားလည်ပြီး အခြေအနေနှင့် အကိုက်ညီဆုံး စကားလုံးကို ရွေးချယ်သုံးစွဲနည်း။",
            formulas: [
                "Nominalization: 'We analyzed the data' → 'Our analysis of the data...'",
                "Collocation: 'mitigate risks', 'foster innovation', 'exert influence'"
            ],
            examples: [
                ("A pragmatic leader balances visionary ambition with operational discipline.", "လက်တွေ့ကျသော ခေါင်းဆောင်တစ်ဦးသည် အနာဂတ်မျှော်မှန်းချက်နှင့် လက်တွေ့လုပ်ငန်းစည်းကမ်းကို မျှတအောင် ထိန်းညှိနိုင်သည်။"),
                ("Proactive risk mitigation prevented costly disruptions down the line.", "ကြိုတင်ကာကွယ်မှုများ ပြုလုပ်နိုင်ခဲ့ခြင်းကြောင့် နောက်ပိုင်းတွင် ကြီးမားသော အနှောင့်အယှက်များ မဖြစ်ပေါ်အောင် တားဆီးနိုင်ခဲ့သည်။")
            ],
            words: [
                EFMWord(word: "pragmatic", phonetic: "/præɡˈmæt.ɪk/", meaning: "solving problems in a sensible, practical way", myanmar: "လက်တွေ့ကျသော", example: "We took a pragmatic approach to budgeting.", level: "C2"),
                EFMWord(word: "mitigate", phonetic: "/ˈmɪt.ɪ.ɡeɪt/", meaning: "to make something less harmful, serious, or painful", myanmar: "လျော့ပါးသက်သာစေသည်", example: "Backup systems mitigate the risk of data loss.", level: "C2")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "Which verb naturally collocates with 'risks' to mean 'reduce severity'?", hint: "___ risks", options: ["mitigate", "escalate", "fabricate"], correctIndex: 0, explanation: "'Mitigate risks' is a standard high-register collocation."),
                EFMPracticeTask(question: "A 'pragmatic' decision is primarily based on ___.", hint: "Practical reality", options: ["practical results", "superstition", "impulsive emotion"], correctIndex: 0, explanation: "'Pragmatic' means realistic and focused on practical outcomes.")
            ]
        ),
        EFMLesson(
            id: "C2-6",
            level: "C2",
            track: "Mastery",
            moduleNumber: "Module 6.6",
            title: "Executive Synthesis & Capstone Mastery",
            myanmarTitle: "အဆင့်မြင့် စွမ်းရည်ပေါင်းစပ် အသုံးချခြင်း (Capstone Mastery)",
            durationMinutes: 22,
            description: "Integrate rhetoric, precision, and structural elegance in capstone communication.",
            grammarFocus: "Parallelism, Triads & Concluding Cadence",
            explanation: "Memorable speeches and executive briefs rely on parallel grammatical structures—matching noun phrases, infinitives, or clauses for rhythm and clarity.",
            myanmarSummary: "သင်ယူခဲ့သမျှ သဒ္ဒါနှင့် ဝေါဟာရစွမ်းရည်အားလုံးကို ပေါင်းစပ်ပြီး ကျစ်လျစ်ခမ်းနားသော ဝါကျဖွဲ့စည်းပုံ (Parallelism) ဖြင့် နိဂုံးချုပ်ပြောဆိုနည်း။",
            formulas: [
                "Parallel Triad: clarity of thought, precision of language, and consistency of action.",
                "Not because it is effortless, but because it is worthwhile."
            ],
            examples: [
                ("True fluency rests on three pillars: clarity of thought, precision of language, and consistency of practice.", "စစ်မှန်သော ဘာသာစကားကျွမ်းကျင်မှုသည် အတွေးကြည်လင်မှု၊ ဘာသာစကားတိကျမှုနှင့် လေ့ကျင့်မှုမှန်ကန်မှု ဟူသော မဏ္ဍိုင်သုံးရပ်ပေါ်တွင် တည်ရှိသည်။"),
                ("Having progressed from foundational phrases to nuanced discourse, you are equipped to communicate anywhere in the world.", "အခြေခံစကားစုများမှ နက်နဲသော ဆွေးနွေးပြောဆိုမှုအဆင့်အထိ တက်လှမ်းနိုင်ခဲ့ပြီဖြစ်၍ ကမ္ဘာ့မည်သည့်နေရာတွင်မဆို ယုံကြည်မှုအပြည့်ဖြင့် ဆက်သွယ်ပြောဆိုနိုင်ပြီ ဖြစ်ပါသည်။")
            ],
            words: [
                EFMWord(word: "articulate", phonetic: "/ɑːˈtɪk.jə.lət/", meaning: "able to express thoughts and feelings easily and clearly", myanmar: "ရှင်းလင်းပြတ်သားစွာ ပြောဆိုနိုင်သော", example: "She is an articulate advocate for education.", level: "C2"),
                EFMWord(word: "culmination", phonetic: "/ˌkʌl.mɪˈneɪ.ʃən/", meaning: "the highest point or end result of a long process", myanmar: "အထွတ်အထိပ် ရလဒ်", example: "This capstone module is the culmination of your hard work.", level: "C2")
            ],
            miniQuiz: [
                EFMPracticeTask(question: "Which sentence demonstrates proper grammatical parallelism?", hint: "Matching verb/noun forms", options: ["She likes reading, writing, and to speak.", "She likes reading, writing, and speaking.", "She likes to read, writing, and speaks."], correctIndex: 1, explanation: "All three items use the parallel -ing form ('reading, writing, and speaking')."),
                EFMPracticeTask(question: "What does 'culmination' refer to?", hint: "Final peak achievement", options: ["A minor delay", "The highest point or final achievement", "An early draft"], correctIndex: 1, explanation: "'Culmination' means the ultimate peak or completion of sustained effort.")
            ]
        )
    ]

    static let allWords: [EFMWord] = lessons.flatMap(\.words)

    static let speakingPhrases: [SpeakingPhrase] = [
        SpeakingPhrase(level: "A1", category: "Introductions", english: "Hello, my name is Min. Nice to meet you.", myanmar: "မင်္ဂလာပါ၊ ကျွန်တော့်နာမည် မင်း ပါ။ တွေ့ရတာ ဝမ်းသာပါတယ်။", tip: "Pause slightly after 'Hello' and smile."),
        SpeakingPhrase(level: "A1", category: "Daily Polite", english: "Could you please speak a little more slowly?", myanmar: "ကျေးဇူးပြု၍ နည်းနည်းလေး ပိုဖြည်းဖြည်း ပြောပေးနိုင်မလား။", tip: "Stress 'please' and 'slowly'."),
        SpeakingPhrase(level: "A1", category: "Time & Place", english: "Our English class starts at nine o'clock in the morning.", myanmar: "ကျွန်တော်တို့ရဲ့ အင်္ဂလိပ်စာသင်တန်း မနက် ၉ နာရီမှာ စပါတယ်။", tip: "Link 'starts_at' smoothly."),
        SpeakingPhrase(level: "A2", category: "Routines", english: "I usually study English for twenty minutes every evening.", myanmar: "ကျွန်တော် ညနေတိုင်း မိနစ် ၂၀ လောက် အင်္ဂလိပ်စာ ပုံမှန်လေ့လာလေ့ရှိတယ်။", tip: "Link 'twenty_minutes' smoothly."),
        SpeakingPhrase(level: "A2", category: "Directions", english: "Excuse me, could you tell me the way to the train station?", myanmar: "တစ်ဆိတ်လောက်ခင်ဗျာ၊ ဘူတာရုံသွားတဲ့လမ်းကို ပြောပြပေးနိုင်မလား။", tip: "Rise your intonation slightly at the end."),
        SpeakingPhrase(level: "A2", category: "Future Plans", english: "I am going to complete all thirty-six lessons step by step.", myanmar: "သင်ခန်းစာ ၃၆ ခုလုံးကို တစ်ဆင့်ချင်း ပြီးအောင်လေ့လာဖို့ စီစဉ်ထားပါတယ်။", tip: "Keep steady rhythm on 'step by step'."),
        SpeakingPhrase(level: "B1", category: "Experience", english: "I have been improving my communication skills every single day.", myanmar: "ကျွန်တော့်ရဲ့ ဆက်သွယ်ပြောဆိုမှု စွမ်းရည်ကို နေ့စဉ်မပြတ် တိုးတက်အောင် လုပ်နေပါတယ်။", tip: "Emphasize 'every single day'."),
        SpeakingPhrase(level: "B1", category: "Workplace", english: "Would you mind reviewing this draft when you have a moment?", myanmar: "အချိန်ရတဲ့အခါ ဒီမူကြမ်းလေးကို တစ်ချက်စစ်ဆေးပေးနိုင်မလား။", tip: "Use a warm, polite rising tone."),
        SpeakingPhrase(level: "B2", category: "Opinions", english: "In my opinion, consistent daily practice matters far more than talent.", myanmar: "ကျွန်တော့်အမြင်အရ နေ့စဉ်ပုံမှန်လေ့ကျင့်မှုက ပါရမီထက် အများကြီး ပိုအရေးကြီးပါတယ်။", tip: "Pause briefly after 'In my opinion'."),
        SpeakingPhrase(level: "B2", category: "Conditionals", english: "If we had started earlier, we would have finished ahead of schedule.", myanmar: "ကျွန်တော်တို့သာ စောစောစီးစီး စခဲ့မယ်ဆိုရင် သတ်မှတ်ချိန်ထက် စောပြီး ပြီးနေလောက်ပြီ။", tip: "Contract 'would have' naturally in speech."),
        SpeakingPhrase(level: "C1", category: "Precision", english: "Not only does structured practice accelerate learning, but it also builds confidence.", myanmar: "စနစ်ကျသော လေ့ကျင့်မှုသည် သင်ယူမှုကို မြန်ဆန်စေရုံသာမက ယုံကြည်မှုကိုပါ တည်ဆောက်ပေးပါသည်။", tip: "Pause slightly before 'but it also'."),
        SpeakingPhrase(level: "C2", category: "Rhetoric", english: "Admittedly, the challenge is substantial; nevertheless, the rewards are transformative.", myanmar: "စိန်ခေါ်မှု ကြီးမားသည်မှာ မှန်သော်လည်း ရရှိမည့် အကျိုးကျေးဇူးမှာ ဘဝကို ပြောင်းလဲစေနိုင်ပါသည်။", tip: "Pause slightly at the semicolon for emphasis.")
    ]

    static let quizQuestions: [QuizQuestion] = [
        QuizQuestion(level: "A1", prompt: "Choose the correct verb: 'They ___ ready for class.'", choices: ["am", "is", "are", "be"], answer: 2, explanation: "With plural subject 'They', use 'are'."),
        QuizQuestion(level: "A1", prompt: "Select the right article: 'She carried ___ umbrella.'", choices: ["a", "an", "are", "two"], answer: 1, explanation: "'Umbrella' starts with a vowel sound, so use 'an'."),
        QuizQuestion(level: "A1", prompt: "Choose the right preposition: 'The meeting starts ___ 9:00 AM.'", choices: ["in", "on", "at", "to"], answer: 2, explanation: "Use 'at' before exact clock times."),
        QuizQuestion(level: "A2", prompt: "Complete the routine: 'My brother ___ coffee every morning.'", choices: ["drink", "drinking", "drinks", "drank"], answer: 2, explanation: "In Present Simple, add -s for 'he/she/it'."),
        QuizQuestion(level: "A2", prompt: "Choose the Past Simple form: 'We ___ Bagan last year.'", choices: ["visit", "visited", "visiting", "visits"], answer: 1, explanation: "'Last year' indicates a finished past action, requiring 'visited'."),
        QuizQuestion(level: "A2", prompt: "Complete the comparison: 'Daily study is ___ than cramming.'", choices: ["good", "better", "best", "more good"], answer: 1, explanation: "'Better' is the comparative form of 'good'."),
        QuizQuestion(level: "B1", prompt: "Choose the Present Perfect sentence:", choices: ["I have finished Module 3.", "I finishing Module 3.", "I am finish Module 3.", "I has finished Module 3."], answer: 0, explanation: "Present Perfect uses 'have/has + past participle'."),
        QuizQuestion(level: "B1", prompt: "Complete the relative clause: 'She is the mentor ___ helped me.'", choices: ["which", "where", "who", "what"], answer: 2, explanation: "Use 'who' when referring to a person."),
        QuizQuestion(level: "B1", prompt: "Polite workplace request: 'Would you mind ___ this file?'", choices: ["check", "checking", "to check", "checked"], answer: 1, explanation: "'Would you mind' is followed by a gerund (-ing)."),
        QuizQuestion(level: "B2", prompt: "Complete the 1st Conditional: 'If you study daily, you ___ fast.'", choices: ["improved", "would improve", "will improve", "improving"], answer: 2, explanation: "First Conditional pairs 'If + Present Simple' with 'will + base verb'."),
        QuizQuestion(level: "B2", prompt: "Choose the best contrast linker: 'Tea is calming, ___ coffee gives an instant boost.'", choices: ["furthermore", "whereas", "therefore", "moreover"], answer: 1, explanation: "'Whereas' contrasts two clauses in one sentence."),
        QuizQuestion(level: "B2", prompt: "Complete the verb pattern: 'She avoided ___ careless errors.'", choices: ["make", "to make", "making", "made"], answer: 2, explanation: "'Avoid' is always followed by a gerund (-ing)."),
        QuizQuestion(level: "C1", prompt: "What does 'albeit' mean in 'a brief, albeit insightful, talk'?", choices: ["because", "although", "therefore", "unless"], answer: 1, explanation: "'Albeit' means 'although' or 'even though'."),
        QuizQuestion(level: "C1", prompt: "Negative inversion: 'Not only ___ she speak English, but she also writes books.'", choices: ["she does", "does", "is", "has"], answer: 1, explanation: "After 'Not only' at the start of a clause, invert 'does' before 'she'."),
        QuizQuestion(level: "C2", prompt: "Mandative subjunctive: 'The board stipulated that every candidate ___ on time.'", choices: ["arrives", "arrive", "arrived", "arriving"], answer: 1, explanation: "Mandative subjunctive uses the bare base verb ('arrive') after 'stipulated that'."),
        QuizQuestion(level: "C2", prompt: "What does 'mitigate' mean in 'mitigate operational risks'?", choices: ["ignore completely", "make less severe", "double in size", "postpone"], answer: 1, explanation: "'Mitigate' means to reduce the severity or impact of something.")
    ]
}
