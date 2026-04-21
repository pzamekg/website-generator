import os
import uuid
import json
from pathlib import Path
import google.generativeai as genai

# Configure API
genai.configure(api_key=os.environ["GOOGLE_API_KEY"])

# Use a working model (adjust if needed)
model = genai.GenerativeModel("gemini-2.5-flash-lite") # change to "gemini-2.5-flash" for better quality but slower response

OUTPUT_DIR = Path("outputs")
OUTPUT_DIR.mkdir(exist_ok=True)


def generate_website(prompt: str) -> dict:
    """
    Generates a static website (HTML + CSS) using Gemini
    """

    system_prompt = """
    You are a professional web developer.

    Generate a simple static website with:
    - index.html
    - styles.css

    Requirements:
    - modern design
    - responsive
    - clean layout
    - semantic HTML
    - NO explanations
    - RETURN ONLY VALID JSON

    Format:
    {
      "html": "...",
      "css": "..."
    }

    HTML must link to styles.css
    """

    full_prompt = f"{system_prompt}\n\nUser request:\n{prompt}"

    response = model.generate_content(full_prompt)

    text = response.text.strip()

    # 🔥 Clean common Gemini formatting issues
    if text.startswith("```"):
        text = text.strip("```")
        text = text.replace("json", "", 1).strip()

    try:
        parsed = json.loads(text)
    except json.JSONDecodeError:
        print("❌ Raw response:\n", text)
        raise

    return parsed


def save_website(files: dict) -> str:
    """
    Saves generated website to disk
    """
    site_id = str(uuid.uuid4())[:8]
    site_path = OUTPUT_DIR / site_id
    site_path.mkdir()

    with open(site_path / "index.html", "w", encoding="utf-8") as f:
        f.write(files["html"])

    with open(site_path / "styles.css", "w", encoding="utf-8") as f:
        f.write(files["css"])

    return str(site_path)


def generate_and_save(prompt: str) -> str:
    files = generate_website(prompt)
    path = save_website(files)
    return path


if __name__ == "__main__":
    prompt = ""
    path = generate_and_save(prompt)

    print(f"✅ Website generated at: {path}")