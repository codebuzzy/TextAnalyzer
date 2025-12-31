//
//  ContentView.swift
//  TextSentimentAnalyzer
//
//  Created by Malti Lale
//

import SwiftUI

struct ContentView: View {
    @State private var reviews: [AppStoreReview] = []
    @State private var sentiments: [SentimentResponse] = []
    @State private var isLoading = false
    @State private var errorMessage = ""
    
    private let sentimentService = SentimentService()
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                // Stats Summary
                if !sentiments.isEmpty {
                    HStack(spacing: 30) {
                        StatCard(
                            icon: "😊",
                            label: "Positive",
                            count: positiveCount,
                            color: .green
                        )
                        StatCard(
                            icon: "😐",
                            label: "Neutral",
                            count: neutralCount,
                            color: .orange
                        )
                        StatCard(
                            icon: "😞",
                            label: "Negative",
                            count: negativeCount,
                            color: .red
                        )
                    }
                    .padding()
                }
                
                // Reviews List
                List {
                    ForEach(Array(reviews.enumerated()), id: \.element.id) { index, review in
                        ReviewRow(
                            review: review,
                            sentiment: sentiments[safe: index]
                        )
                    }
                }
                .listStyle(.plain)
                
                // Error Message
                if !errorMessage.isEmpty {
                    Text(errorMessage)
                        .foregroundColor(.red)
                        .padding()
                }
                
                // Analyze Button
                Button {
                    Task { await analyzeReviews() }
                } label: {
                    if isLoading {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    } else {
                        Text("Analyze All Reviews")
                            .fontWeight(.semibold)
                    }
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(10)
                .padding(.horizontal)
                .disabled(isLoading)
            }
            .navigationTitle("Review Analyzer")
            .navigationBarTitleDisplayMode(.large)
        }
        .onAppear {
            reviews = AppStoreReview.mockReviews
        }
    }
    
    // MARK: - Analysis Function
    private func analyzeReviews() async {
        isLoading = true
        errorMessage = ""
        sentiments = []
        
        do {
            let reviewTexts = reviews.map { $0.body }
            sentiments = try await sentimentService.analyzeBatch(reviews: reviewTexts)
        } catch {
            errorMessage = "Error: \(error.localizedDescription)\nMake sure FastAPI is running at http://127.0.0.1:8000"
        }
        
        isLoading = false
    }
    
    // MARK: - Sentiment Stats
    private var positiveCount: Int {
        sentiments.filter { $0.sentiment.uppercased() == "POSITIVE" }.count
    }
    
    private var neutralCount: Int {
        sentiments.filter { $0.sentiment.uppercased() == "NEUTRAL" }.count
    }
    
    private var negativeCount: Int {
        sentiments.filter { $0.sentiment.uppercased() == "NEGATIVE" }.count
    }
}

// MARK: - Review Row Component
struct ReviewRow: View {
    let review: AppStoreReview
    let sentiment: SentimentResponse?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            // Header
            HStack {
                Text(review.reviewerNickname)
                    .font(.headline)
                Spacer()
                HStack(spacing: 2) {
                    ForEach(0..<5) { index in
                        Image(systemName: index < review.rating ? "star.fill" : "star")
                            .foregroundColor(.yellow)
                            .font(.caption)
                    }
                }
            }
            
            // Title
            Text(review.title)
                .font(.subheadline)
                .fontWeight(.semibold)
            
            // Body
            Text(review.body)
                .font(.caption)
                .foregroundColor(.secondary)
            
            // Sentiment Badge
            if let sentiment = sentiment {
                HStack {
                    Text(sentiment.sentiment.uppercased())
                        .font(.caption2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(sentimentColor(sentiment.sentiment))
                        .cornerRadius(5)
                    
                    Text("\(Int(sentiment.confidence * 100))% confident")
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
            }
            
            // Date
            Text(review.date)
                .font(.caption2)
                .foregroundColor(.gray)
        }
        .padding(.vertical, 8)
    }
    
    private func sentimentColor(_ sentiment: String) -> Color {
        switch sentiment.uppercased() {
        case "POSITIVE": return .green
        case "NEGATIVE": return .red
        default: return .orange
        }
    }
}

// MARK: - Stat Card Component
struct StatCard: View {
    let icon: String
    let label: String
    let count: Int
    let color: Color
    
    var body: some View {
        VStack(spacing: 5) {
//            Text(icon)
//                .font(.title)
            Text("\(count)")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(color)
            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(10)
        
        .overlay(content: {
            RoundedRectangle(cornerRadius: 10)
                .stroke(color, lineWidth: 1)
                
        })
    }
}

// MARK: - Safe Array Access
extension Collection {
    subscript(safe index: Index) -> Element? {
        indices.contains(index) ? self[index] : nil
    }
}
