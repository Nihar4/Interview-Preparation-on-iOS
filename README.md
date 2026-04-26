# Interview-Preparation-on-iOS

Native SwiftUI iOS app for the CMPE 277 assignment:
`Designing Intelligent Agents: From FAQ Assistants to Interview Preparation on iOS`

## Student

- Name: `Nihar Patel`
- ID: `019158958`
- GitHub: [Nihar4/Interview-Preparation-on-iOS](https://github.com/Nihar4/Interview-Preparation-on-iOS)

## Project Summary

This app combines three layers into one iPhone experience:

- `Interview Preparation Agent`
  - generates mock interview questions
  - evaluates user answers
  - returns rubric-based feedback
- `Technical FAQ Agent`
  - answers technical concept questions
  - reinforces learning with follow-up prompts
- `Personal Assistant Agent Platform`
  - merges both agents into one daily study loop
  - provides focused guidance inside the app

## LLM Integration

The app supports a real LLM through the NVIDIA-compatible OpenAI API format.

- Base URL: `https://integrate.api.nvidia.com/v1`
- Model: `moonshotai/kimi-k2-instruct-0905`
- App service: [NVIDIAOpenAIService.swift](/Users/spartan/277/Designing%20Intelligent%20Agents/AgenticPrep/Services/NVIDIAOpenAIService.swift:1)

Credentials are not stored in Git.
To run the live version, paste your API key in the app's `Settings` tab or launch the simulator with environment variables.

## How To Run

1. Open [AgenticPrep.xcodeproj](/Users/spartan/277/Designing%20Intelligent%20Agents/AgenticPrep.xcodeproj).
2. Select the `AgenticPrep` scheme.
3. Choose an iPhone simulator.
4. Press `Cmd + R`.
5. In the `Settings` tab, paste your NVIDIA API key to enable live LLM responses.

If no API key is entered, the app stays usable in `Demo Mode`.

## Main Screens

- `Home`
  - assistant overview
  - live or demo mode indicator
- `Interview`
  - generated interview prompt
  - answer box
  - evaluation feedback
- `FAQ`
  - technical question search
  - live FAQ generation
- `Progress`
  - confidence curve
  - study outcome cards
- `Settings`
  - local LLM configuration

## Project Files

- App source: [AgenticPrep](/Users/spartan/277/Designing%20Intelligent%20Agents/AgenticPrep)
- Xcode project: [AgenticPrep.xcodeproj](/Users/spartan/277/Designing%20Intelligent%20Agents/AgenticPrep.xcodeproj)
- Architecture Mermaid: [architecture.mmd](/Users/spartan/277/Designing%20Intelligent%20Agents/docs/architecture.mmd)
- Submission report: [docs/report/CMPE277_Submission_Report.docx](/Users/spartan/277/Designing%20Intelligent%20Agents/docs/report/CMPE277_Submission_Report.docx)

## Submission Notes

- The repository does not include API credentials.
- The report includes real simulator screenshots from the app.
- The Mermaid architecture file can be pasted into any Mermaid-compatible editor to export a diagram image.
