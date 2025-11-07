import Foundation

// Modo de foco de la sesión
enum FocusMode { case normal, extreme }

// Parámetros globales de la economía del juego
enum EconomyConfig {
    /// Cookies/minuto base (sin edificios)
    static let baseCPM: Double = 1.0

    /// Multiplicador de recompensa si la sesión fue en modo Extremo y se completó
    static let extremeMultiplier: Double = 1.5

    /// Factor de encarecimiento por cada compra de un edificio (precio_n = base * gamma^owned)
    static let priceGamma: Double = 1.15
}
