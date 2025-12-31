from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from textblob import TextBlob
from pydantic import BaseModel
from typing import List

app = FastAPI(title="Review Sentiment Analyzer", version="1.0.0")

# Enable CORS for iOS app
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)

# Pydantic model for batch reviews
class BatchReviews(BaseModel):
    reviews: List[str]

@app.get("/")
def read_root():
    return {
        "message": "App Store Review Sentiment Analyzer",
        "status": "running",
        "endpoints": ["/analyze", "/analyze-batch"]
    }

class Review(BaseModel):
    text: str

@app.post("/analyze")
def analyze_sentiment(review: Review):
    blob = TextBlob(review.text)
    polarity = blob.sentiment.polarity
    sentiment = "POSITIVE" if polarity > 0 else "NEGATIVE" if polarity < 0 else "NEUTRAL"
    return {
        "sentiment": sentiment,
        "confidence": abs(polarity)
    }

@app.post("/analyze-batch", response_model=List[dict])
def analyze_batch_reviews(batch: BatchReviews):  # Use Pydantic model
    results = []
    for review_text in batch.reviews:  # Access via batch.reviews
        blob = TextBlob(review_text)
        polarity = blob.sentiment.polarity
        sentiment = "POSITIVE" if polarity > 0 else "NEGATIVE" if polarity < 0 else "NEUTRAL"
        results.append({
            "sentiment": sentiment,
            "confidence": abs(polarity) if polarity != 0 else 0.5
        })
    return results
