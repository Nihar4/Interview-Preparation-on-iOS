# Architecture Mermaid

Use the Mermaid source in [architecture.mmd](/Users/spartan/277/Designing%20Intelligent%20Agents/docs/architecture.mmd) to generate the architecture image for the submission report or slides.

```mermaid
flowchart LR
    A["Agentic Era Problem\nStudents need better interview prep and on-demand concept review"]

    subgraph B["Learning & Preparation Layer"]
        B1["Interview Preparation Agent\n- Simulated interviews\n- Practice questions\n- Real-time feedback\n- Performance improvement"]
        B2["Technical FAQ Agent\n- Structured knowledge base\n- FAQ generation\n- Concept reinforcement\n- On-demand learning"]
    end

    C["Personal Assistant Agent Platform\n- Combines interview + FAQ agents\n- Personalized guidance\n- Continuous learning loop"]
    D["iOS Application Integration\n- SwiftUI mobile app\n- Native tabbed experience\n- Live LLM settings\n- On-demand assistance"]
    E["LLM Provider\nNVIDIA-compatible OpenAI endpoint\nmoonshotai/kimi-k2-instruct-0905"]
    F["Outcomes\n- Smarter preparation\n- Continuous learning\n- Intelligent assistance"]

    A --> B1
    A --> B2
    B1 --> C
    B2 --> C
    E --> B1
    E --> B2
    C --> D
    D --> F
```
