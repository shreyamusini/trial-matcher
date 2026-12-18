from fastapi import FastAPI

app = FastAPI(title="Trial Matcher")

@app.get("/health")
def health():
    return {"status" : "ok"}