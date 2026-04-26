from pathlib import Path

from docx import Document
from docx.enum.section import WD_SECTION
from docx.enum.text import WD_ALIGN_PARAGRAPH
from docx.oxml import OxmlElement
from docx.oxml.ns import qn
from docx.shared import Inches, Pt


ROOT = Path(__file__).resolve().parents[2]
DOC_PATH = ROOT / "docs" / "report" / "CMPE277_Submission_Report.docx"
SCREENSHOTS = ROOT / "docs" / "screenshots"
ARCHITECTURE = ROOT / "docs" / "architecture.png"


def set_cell_shading(cell, color: str) -> None:
    tc_pr = cell._tc.get_or_add_tcPr()
    shading = OxmlElement("w:shd")
    shading.set(qn("w:fill"), color)
    tc_pr.append(shading)


def set_base_style(doc: Document) -> None:
    normal = doc.styles["Normal"]
    normal.font.name = "Aptos"
    normal.font.size = Pt(11)


def add_centered_paragraph(doc: Document, text: str, size: int, bold: bool = False) -> None:
    paragraph = doc.add_paragraph()
    paragraph.alignment = WD_ALIGN_PARAGRAPH.CENTER
    run = paragraph.add_run(text)
    run.bold = bold
    run.font.size = Pt(size)


def add_heading(doc: Document, text: str) -> None:
    paragraph = doc.add_paragraph()
    run = paragraph.add_run(text)
    run.bold = True
    run.font.size = Pt(15)


def add_bullets(doc: Document, items: list[str]) -> None:
    for item in items:
        doc.add_paragraph(item, style="List Bullet")


def add_image_page(doc: Document, title: str, image_path: Path, caption: str, width: float = 3.1) -> None:
    doc.add_page_break()
    add_heading(doc, title)
    paragraph = doc.add_paragraph()
    paragraph.alignment = WD_ALIGN_PARAGRAPH.CENTER
    paragraph.add_run().add_picture(str(image_path), width=Inches(width))
    caption_paragraph = doc.add_paragraph()
    caption_paragraph.alignment = WD_ALIGN_PARAGRAPH.CENTER
    caption_run = caption_paragraph.add_run(caption)
    caption_run.italic = True


doc = Document()
set_base_style(doc)

section = doc.sections[0]
section.top_margin = Inches(0.75)
section.bottom_margin = Inches(0.75)
section.left_margin = Inches(0.85)
section.right_margin = Inches(0.85)

add_centered_paragraph(doc, "Name: Nihar Patel", 15, True)
add_centered_paragraph(doc, "ID: 019158958", 13, True)
doc.add_paragraph()
add_centered_paragraph(
    doc,
    "Designing Intelligent Agents: From FAQ Assistants to Interview Preparation on iOS",
    16,
    True,
)
doc.add_paragraph()
add_centered_paragraph(doc, "CMPE 277 Submission Report", 13)

doc.add_page_break()
add_heading(doc, "1. Project Overview")
doc.add_paragraph(
    "This project implements a native SwiftUI iOS application that combines an Interview "
    "Preparation Agent, a Technical FAQ Agent, and a Personal Assistant layer into one "
    "mobile experience."
)
add_heading(doc, "2. Assignment Requirements Covered")
requirements = [
    "Interview Preparation Agent with generated prompts, follow-up practice, and answer evaluation.",
    "Technical FAQ Agent with on-demand concept questions and LLM-backed answers.",
    "Personal Assistant platform that combines both learning modes in one mobile app.",
    "iOS integration through SwiftUI with tabs for Home, Interview, FAQ, Progress, and Settings.",
    "Continuous learning outcomes through feedback, progress tracking, and guided improvement.",
]
add_bullets(doc, requirements)

add_heading(doc, "3. LLM Integration")
doc.add_paragraph(
    "The app uses a live LLM through the NVIDIA-compatible OpenAI API format. The configured "
    "model is moonshotai/kimi-k2-instruct-0905. API credentials are entered locally in the app's "
    "Settings tab and are not stored in the Git repository."
)

add_heading(doc, "4. GitHub Repository")
repo_paragraph = doc.add_paragraph()
repo_paragraph.add_run("Repository: ").bold = True
repo_paragraph.add_run("https://github.com/Nihar4/Interview-Preparation-on-iOS")

add_image_page(
    doc,
    "5. Architecture Diagram",
    ARCHITECTURE,
    "Final architecture diagram used in the project submission.",
    width=6.2,
)

screens = [
    ("6. Home Screen", SCREENSHOTS / "home-top-live.jpg", "Home tab in live mode."),
    (
        "7. Home Screen After Scroll",
        SCREENSHOTS / "home-bottom-live.jpg",
        "Home tab lower section after scrolling.",
    ),
    (
        "8. Interview Prompt",
        SCREENSHOTS / "interview-top-live.jpg",
        "Interview mode showing a generated prompt and follow-up question.",
    ),
    (
        "9. Interview Sample Input",
        SCREENSHOTS / "interview-input-live.jpg",
        "Interview mode with a typed sample answer.",
    ),
    (
        "10. Interview Feedback Output",
        SCREENSHOTS / "interview-feedback-live.jpg",
        "Interview mode with live rubric feedback after evaluating the answer.",
    ),
    (
        "11. Interview Feedback After Scroll",
        SCREENSHOTS / "interview-feedback-scroll-live.jpg",
        "Interview mode lower feedback section after scrolling.",
    ),
    (
        "12. FAQ Screen",
        SCREENSHOTS / "faq-top-live.jpg",
        "FAQ mode showing the question interface.",
    ),
    (
        "13. FAQ Sample Output",
        SCREENSHOTS / "faq-sample-output-live.jpg",
        "FAQ mode with sample user input and live LLM response.",
    ),
    (
        "14. FAQ After Scroll",
        SCREENSHOTS / "faq-bottom-live.jpg",
        "FAQ lower section after scrolling.",
    ),
    (
        "15. Progress Screen",
        SCREENSHOTS / "progress-top.jpg",
        "Progress tab with metrics and overview cards.",
    ),
    (
        "16. Progress After Scroll",
        SCREENSHOTS / "progress-bottom.jpg",
        "Progress tab lower section after scrolling.",
    ),
    (
        "17. Settings Screen",
        SCREENSHOTS / "settings-full-live.jpg",
        "Settings tab used to enable live LLM mode with the API key.",
    ),
]

for title, image_path, caption in screens:
    add_image_page(doc, title, image_path, caption)

doc.save(DOC_PATH)
print(f"Saved {DOC_PATH}")
