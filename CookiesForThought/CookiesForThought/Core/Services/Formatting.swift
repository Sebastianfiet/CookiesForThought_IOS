import Foundation

extension Double {
    var abbrev: String {
        let v = self
        if v >= 1_000_000_000_000 { return String(format: "%.1fT", v/1e12) }
        if v >= 1_000_000_000     { return String(format: "%.1fB", v/1e9) }
        if v >= 1_000_000         { return String(format: "%.1fM", v/1e6) }
        if v >= 1_000             { return String(format: "%.1fK", v/1e3) }
        return v == floor(v) ? String(format: "%.0f", v) : String(format: "%.2f", v)
    }
}

extension Int64 { var abbrev: String { Double(self).abbrev } }
extension Int   { var abbrev: String { Double(self).abbrev } }
