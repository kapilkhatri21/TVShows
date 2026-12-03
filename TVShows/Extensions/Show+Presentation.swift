import Foundation

// Formatting lives outside the View (no UIKit / SwiftUI here).
extension Show {
    var posterURL: URL? {
        (image?.medium ?? image?.original).flatMap { URL(string: $0.replacingOccurrences(of: "http://", with: "https://")) }
    }
    var ratingText: String {
        guard let r = rating?.average else { return "No rating" }
        return String(format: "★ %.1f", r)
    }
    var genresText: String { genres.isEmpty ? "No genre" : genres.joined(separator: ", ") }
    var languageText: String { language ?? "Unknown" }
    var plainSummary: String {
        guard let s = summary, !s.isEmpty else { return "No description available." }
        return s.replacingOccurrences(of: "<[^>]+>", with: "", options: .regularExpression)
    }
    var releaseText: String {
        var parts: [String] = []
        if let p = premiered { parts.append("Premiered: \(p)") }
        if let e = ended { parts.append("Ended: \(e)") }
        if let s = status { parts.append("Status: \(s)") }
        return parts.isEmpty ? "Release info unavailable" : parts.joined(separator: "\n")
    }
}
