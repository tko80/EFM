# EFM — English For Me (Academy Edition v2.0)

An offline-first iPhone English-learning academy app (iOS 16+) covering **Basic (A1–A2)**, **Intermediate (B1–B2)**, and **Advanced Mastery (C1–C2)** with bilingual English + Myanmar support.

## What's New in v2.0

- **Academy Dashboard UI:** Current CEFR tier badge, course completion roadmap, "Up Next" recommended module card, 3-stage track breakdown (`Basic`, `Intermediate`, `Advanced`), and `EN + MM` quick toggle.
- **Structured Curriculum (`EFMCurriculum.swift`):** 13 comprehensive modules across A1 to C2 with grammar formulas, Myanmar summaries, real-life audio examples, phonetic vocabulary, and interactive in-lesson Quick Check exercises.
- **Vocabulary Bank:** Filterable by CEFR level (`A1`–`C2`) and saved bookmarks, searchable in both English and Myanmar, with phonetic guides and audio playback.
- **Speaking Studio:** Level-tagged pronunciation drills with normal (`1.0x`) and slow (`0.75x`) speech speed toggle.
- **Placement & Exam:** 10-question CEFR assessment covering A1 through C2 with instant explanations and best-score tracking.
- **GitHub Actions IPA Builder:** `.github/workflows/build-unsigned-ipa.yml` builds `EFM-unsigned.ipa` automatically on push or manual dispatch.

## Build IPA with GitHub Actions

1. Upload the contents inside `EFM-main/` (`EFM/`, `EFM.xcodeproj/`, `.github/`, `README.md`, `.gitignore`, `.gitattributes`) to the root of your GitHub repository.
2. Open **Actions** in GitHub, select **Build EFM unsigned IPA**, and click **Run workflow**.
3. Download the **EFM-unsigned-IPA** artifact and extract `EFM-unsigned.ipa`.
4. Sideload onto your iPhone using Sideloadly or AltStore.
