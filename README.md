# Interview-Preparation-on-iOS

Native SwiftUI iOS app for the CMPE 277 assignment:
`Designing Intelligent Agents: From FAQ Assistants to Interview Preparation on iOS`

## Student

- Name: `Nihar Patel`
- ID: `019158958`
- GitHub: [Nihar4/Interview-Preparation-on-iOS](https://github.com/Nihar4/Interview-Preparation-on-iOS)

## Project Summary

This iOS app combines:

- `Interview Preparation Agent`
- `Technical FAQ Agent`
- `Personal Assistant Agent Platform`

The app delivers all three through a single SwiftUI iPhone experience with live LLM support and a local settings screen for configuration.

## Architecture Diagram

The repository now includes the final architecture image:

![Architecture Diagram](docs/architecture.png)

## LLM Integration

The app supports a real LLM through the NVIDIA-compatible OpenAI API format.

- Base URL: `https://integrate.api.nvidia.com/v1`
- Model: `moonshotai/kimi-k2-instruct-0905`
- Live service: `AgenticPrep/Services/NVIDIAOpenAIService.swift`

Credentials are not stored in Git.
To run the live version, paste your API key in the app's `Settings` tab after launching the app in Xcode.

## How To Run

1. Open `AgenticPrep.xcodeproj` in Xcode.
2. Select the `AgenticPrep` scheme.
3. Choose an iPhone simulator.
4. Press `Cmd + R`.
5. Open the `Settings` tab and paste your NVIDIA API key to enable live mode.

If no API key is entered, the app stays usable in `Demo Mode`.

## Screenshots

### Home

![Home Top](docs/screenshots/home-top-live.jpg)
![Home Mid](docs/screenshots/home-mid-live.jpg)
![Home Bottom](docs/screenshots/home-bottom-live.jpg)

### Interview

![Interview Prompt](docs/screenshots/interview-top-live.jpg)
![Interview Input](docs/screenshots/interview-input-live.jpg)
![Interview Feedback](docs/screenshots/interview-feedback-live.jpg)
![Interview Feedback Scroll](docs/screenshots/interview-feedback-scroll-live.jpg)
![Interview Lower Screen](docs/screenshots/interview-bottom-live.jpg)

### FAQ

![FAQ Top](docs/screenshots/faq-top-live.jpg)
![FAQ Sample Output](docs/screenshots/faq-sample-output-live.jpg)
![FAQ Lower Screen](docs/screenshots/faq-bottom-live.jpg)

### Progress

![Progress Top](docs/screenshots/progress-top.jpg)
![Progress Bottom](docs/screenshots/progress-bottom.jpg)

### Settings

![Settings Full](docs/screenshots/settings-full-live.jpg)

## Submission Files

- Xcode project: `AgenticPrep.xcodeproj`
- App source: `AgenticPrep/`
- Architecture image: `docs/architecture.png`
- Submission report: `docs/report/CMPE277_Submission_Report.docx`
- Screenshot set: `docs/screenshots/`

## Submission Notes

- The repository does not include API credentials.
- The report includes the architecture image plus expanded simulator screenshots.
- The screenshots include scrolled screens and sample input/output states.
