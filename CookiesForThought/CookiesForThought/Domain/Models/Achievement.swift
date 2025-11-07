import Foundation

enum AchvKind: Hashable {
    case totalCookies(Int64)        // umbral en cookies totales
    case sessionsCompleted(Int)     // umbral en sesiones completadas
    case longestSessionMinutes(Int) // umbral en minutos
}

struct Achievement: Identifiable, Hashable {
    let id: Int
    let title: String
    let detail: String
    let kind: AchvKind

    // Progreso/unlock contra el estado global
    func progress(in app: AppState) -> (current: Int64, target: Int64, unlocked: Bool) {
        switch kind {
        case .totalCookies(let target):
            let cur = Int64(app.walletTotal)
            return (cur, target, cur >= target)
        case .sessionsCompleted(let target):
            let cur = Int64(app.sessionsCompleted)
            return (cur, Int64(target), cur >= Int64(target))
        case .longestSessionMinutes(let target):
            let cur = Int64(app.longestSessionMinutes)
            return (cur, Int64(target), cur >= Int64(target))
        }
    }
}
