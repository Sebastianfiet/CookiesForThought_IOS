import Foundation

struct Building: Identifiable, Hashable, Codable {
    let id: Int
    let name: String
    let baseCost: Double
    let cpm: Double        // cookies/min por unidad
    var owned: Int         // cuántas posee

    // CPM total según cantidad poseída
    var cpmTotal: Double { cpm * Double(owned) }

    // Precio del próximo (owned actual -> siguiente costo)
    func nextCost(gamma: Double) -> Int {
        let cost = baseCost * pow(gamma, Double(owned))
        return Int(cost.rounded())
    }
}

