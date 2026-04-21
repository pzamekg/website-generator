from pathlib import Path
from zipfile import ZipFile

from fastapi import FastAPI, HTTPException
from fastapi.responses import FileResponse
from pydantic import BaseModel

from script import generate_and_save

app = FastAPI()

OUTPUT_DIR = Path("/app/outputs")
OUTPUT_DIR.mkdir(exist_ok=True)

class Request(BaseModel):
    prompt: str

@app.post("/api/generate")
def generate(req: Request):
    site_dir = Path(generate_and_save(req.prompt))

    if not site_dir.exists() or not site_dir.is_dir():
        raise HTTPException(status_code=500, detail=f"Generated site directory not found: {site_dir}")

    zip_path = OUTPUT_DIR / f"{site_dir.name}.zip"

    with ZipFile(zip_path, "w") as zip_file:
        for file_path in site_dir.rglob("*"):
            if file_path.is_file():
                zip_file.write(file_path, arcname=file_path.relative_to(site_dir))

    return {
        "message": "Website generated successfully",
        "site_id": site_dir.name,
        "download_url": f"/api/download/{zip_path.name}"
    }

@app.get("/api/download/{filename}")
def download_file(filename: str):
    file_path = OUTPUT_DIR / filename

    if not file_path.exists() or not file_path.is_file():
        raise HTTPException(status_code=404, detail=f"File not found: {file_path}")

    return FileResponse(
        path=file_path,
        filename=filename,
        media_type="application/zip"
    )