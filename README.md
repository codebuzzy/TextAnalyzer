# 📱 App Store Review Sentiment Analyzer

An end-to-end sentiment analysis application that analyzes the tone of App Store reviews using **FastAPI (Python)** for the backend and **SwiftUI (iOS)** for the frontend.

---

## 🚀 Overview

This project demonstrates a simple yet complete **Sentiment Analysis System** that runs locally.

- **Backend:** FastAPI app using [TextBlob](https://textblob.readthedocs.io) for Natural Language Processing (NLP).
- **Frontend:** iOS app built in SwiftUI with async/await networking.
- **Goal:** Allow users to write an app review and instantly view whether the sentiment is *Positive*, *Negative*, or *Neutral*.

---

## 🧠 Features

- Sentiment analysis using TextBlob polarity.
- Minimal REST API endpoint (`/analyze`).
- Native iOS SwiftUI interface for real-time review analysis.
- Displays sentiment and confidence score.

---

## 🗂️ Project Structure

📦 app-store-review-analyzer
┣ 📂 backend
┃ ┗ 📜 main.py
┣ 📂 ios
┃ ┗ 📜 ContentView.swift
┃ ┗ 📜 SentimentService.swift
┣ 📜 README.md
┗ 📜 requirements.txt

---

## ⚙️ Backend Setup (FastAPI)

### 1️⃣ Create a virtual environment and install dependencies

python3 -m venv venv
source venv/bin/activate

pip install fastapi uvicorn textblob pydantic
python -m textblob.download_corpora


### 2️⃣ Run the FastAPI app

uvicorn main:app --reload


Your API should now be live at:
http://127.0.0.1:8000


#### Example request:

POST http://127.0.0.1:8000/analyze
Body:
{
"text": "I love this app! It's fantastic."
}

Response:
{
"sentiment": "POSITIVE",
"confidence": 0.8,
"polarity": 0.8
}


---

## 🧩 iOS Frontend Setup (SwiftUI)

1. Open Xcode and create a new SwiftUI App project.
2. Add the following files:

   - `SentimentService.swift` (handles API interaction)
   - `ContentView.swift` (UI + user interaction)
3. Update the API endpoint if needed (replace `localhost` with your machine’s local IP for physical devices).

**Run the app ➜ Type a review ➜ Tap “Analyze Sentiment.”**

---

## 🖼️ Demo

| Input Review | Output Sentiment |
|---------------|------------------|
| “Love the UI and smooth performance.” | ✅ POSITIVE (0.75) |
| “The app crashes often.” | ❌ NEGATIVE (0.60) |
| “It’s okay, nothing special.” | 😐 NEUTRAL (0.05) |

---

## 🧩 API Reference

| Method | Endpoint | Description |
|--------|-----------|-------------|
| `GET` | `/` | Returns status and metadata. |
| `POST` | `/analyze` | Analyzes sentiment from input text. |

---

## 🧠 Future Enhancements

- Add batch analysis for multiple reviews.
- Integrate CoreML or Hugging Face transformers for advanced sentiment analysis.
- Store analyzed results using SQLite or Firebase.
- Build analytics dashboard in SwiftUI.

---

## 🤝 Contributing

Feature suggestions are welcome!  

---

## 🪪 License
This project is licensed under the MIT License.  
See `LICENSE` file for more details.

---

## 👨‍💻 Author

**Malti Lale**  
iOS Developer | AI Enthusiast  
📬 LinkedIn: https://www.linkedin.com/in/maltimaurya
🧠 Medium: https://medium.com/@maltilale






