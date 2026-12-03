# EFM — English For Me

An offline-first iPhone English-learning app (iOS 16+, including iOS 17) with a blue-and-white interface.

## Features

- CEFR learning path: A1, A2, B1, B2, C1 and C2
- 12 starter lessons with explanations, example sentences and key vocabulary
- English text-to-speech for lesson examples and vocabulary
- Searchable vocabulary list and saved/bookmarked words
- Speaking/listening repeat practice using built-in iOS speech synthesis
- Multiple-choice quiz with explanations, score and best-score tracking
- Local progress tracking: completed lessons, saved words, quiz attempts and study days
- Daily local notification reminder (no server or Firebase required)
- Local JSON backup export and restore
- Learning content and progress work offline after installation

## Build IPA with GitHub Actions

1. Create a new GitHub repository and upload the contents of this folder (the `EFM` folder and `EFM.xcodeproj` must be at the repository root).
2. Open **Actions** in GitHub.
3. Select **Build EFM unsigned IPA** and choose **Run workflow**, or push a commit to `main`.
4. When the workflow succeeds, open the workflow run and download the **EFM-unsigned-IPA** artifact.
5. Extract the artifact ZIP. It contains `EFM-unsigned.ipa`.
6. Install/sign the IPA using Sideloadly with your Apple ID. The GitHub artifact is unsigned and cannot be installed directly by iOS.

## Notes

- Bundle ID: `com.tinwinko.efm`
- iPhone only; deployment target iOS 16.0.
- Reminders require notification permission. Enable them in EFM Settings.
- Speech playback uses the English voice installed on the iPhone.
- Backup files are stored/shared by the user; EFM does not upload learning data to a cloud service.
- The included lessons are starter learning material, not a complete accredited CEFR textbook. The quiz and practice features use the bundled content.
