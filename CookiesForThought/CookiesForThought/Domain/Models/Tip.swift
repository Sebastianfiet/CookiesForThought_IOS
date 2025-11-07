import Foundation

struct Tip: Identifiable, Codable, Equatable {
    let id: Int
    let category: TipCategory
    let text: String
    let thresholdCookies: Int64
}
