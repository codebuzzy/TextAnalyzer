//
//  SentimentService.swift
//  TextSentimentAnalyzer
//
//  Created by Malti Lale
//
import Foundation

// MARK: - Models
struct AppStoreReview: Identifiable {
    let id = UUID()
    let title: String
    let body: String
    let rating: Int
    let reviewerNickname: String
    let date: String
}

struct SentimentResponse: Codable {
    let sentiment: String
    let confidence: Double
}

// MARK: - Mock Data
extension AppStoreReview {
    static let mockReviews: [AppStoreReview] = [
        AppStoreReview(
            title: "Amazing app!",
            body: "This app is absolutely fantastic! Love the design and features. Highly recommend to everyone!",
            rating: 5,
            reviewerNickname: "HappyUser123",
            date: "2025-12-30"
        ),
        AppStoreReview(
            title: "Terrible experience",
            body: "Constant crashes and bugs. Very disappointed. Customer service never responded. Waste of money.",
            rating: 1,
            reviewerNickname: "AngryCustomer",
            date: "2025-12-29"
        ),
        AppStoreReview(
            title: "Pretty good",
            body: "It's decent for what it does. Some features could be improved but overall satisfied.",
            rating: 4,
            reviewerNickname: "John_Doe",
            date: "2025-12-28"
        ),
        AppStoreReview(
            title: "Not what I expected",
            body: "The app doesn't work as advertised. Many features are missing and the UI is confusing.",
            rating: 2,
            reviewerNickname: "DisappointedUser",
            date: "2025-12-27"
        ),
        AppStoreReview(
            title: "Love it!",
            body: "Best purchase ever! The app has exceeded my expectations. Fast, reliable, and beautiful interface.",
            rating: 5,
            reviewerNickname: "TechFan99",
            date: "2025-12-26"
        ),
        AppStoreReview(
            title: "Okay, nothing special",
            body: "It works fine but nothing groundbreaking. There are better alternatives out there.",
            rating: 3,
            reviewerNickname: "AverageJoe",
            date: "2025-12-25"
        ),
        AppStoreReview(
            title: "Outstanding!",
            body: "Incredible app with amazing customer support. The developers really care about their users!",
            rating: 5,
            reviewerNickname: "LoyalFan",
            date: "2025-12-24"
        ),
        AppStoreReview(
            title: "Horrible",
            body: "Absolute garbage. Don't waste your time or money. Deleted after 5 minutes.",
            rating: 1,
            reviewerNickname: "RegretfulBuyer",
            date: "2025-12-23"
        )
    ]
}

class SentimentService {
    func analyzeBatch(reviews: [String]) async throws -> [SentimentResponse] {
        guard let url = URL(string: "http://127.0.0.1:8000/analyze-batch") else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        let body = ["reviews": reviews]
        request.httpBody = try JSONEncoder().encode(body)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        
        let results = try JSONDecoder().decode([SentimentResponse].self, from: data)
        return results
    }
}
