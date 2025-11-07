import Foundation
import Combine

/// Estado global simple para iOS.
final class AppState: ObservableObject {

    // MARK: - Singleton
    static let shared = AppState()
    private init() {
        self.buildings = SeedData.buildings
        self.tips = SeedData.tips
    }

    // MARK: - Wallet
    @Published var walletCurrent: Int = 0
    @Published var walletTotal:   Int = 0

    // MARK: - Preferencias
    @Published var soundEnabled: Bool = true
    @Published var vibrateEnabled: Bool = true

    // MARK: - Tips
    @Published var tips: [Tip] = []              // <- vuelve a existir
    /// Desbloqueo por cookies totales
    func isTipUnlocked(_ tip: Tip) -> Bool {
        // tip.thresholdCookies suele ser Int64; convertimos walletTotal a Int64
        return Int64(walletTotal) >= tip.thresholdCookies
    }

    // MARK: - Store (edificios)
    @Published var buildings: [Building] = []

    /// CPM total = base + suma por edificios
    var cpm: Double {
        EconomyConfig.baseCPM + buildings.reduce(0) { $0 + $1.cpmTotal }
    }

    // MARK: - Sesión
    @Published var isRunning: Bool = false
    @Published var mode: FocusMode = .normal
    @Published var targetMinutes: Int = 25
    @Published var secondsElapsed: Int = 0
    @Published var cpmAtStart: Double = EconomyConfig.baseCPM

    // Métricas (para Stats/Achievements)
    @Published var sessionsStarted: Int = 0
    @Published var sessionsCompleted: Int = 0
    @Published var longestSessionMinutes: Int = 0

    // MARK: - Helpers calculados
    var secondsTotal: Int { targetMinutes * 60 }
    var progress: Double {
        guard secondsTotal > 0 else { return 0 }
        return Double(secondsElapsed) / Double(secondsTotal)
    }

    // MARK: - Store API
    func nextPrice(for b: Building) -> Int {
        b.nextCost(gamma: EconomyConfig.priceGamma)
    }

    func canBuy(_ b: Building) -> Bool {
        walletCurrent >= nextPrice(for: b)
    }

    func buy(_ b: Building) {
        guard let idx = buildings.firstIndex(where: { $0.id == b.id }) else { return }
        let price = nextPrice(for: buildings[idx])
        guard walletCurrent >= price else { return }
        walletCurrent -= price
        buildings[idx].owned += 1
    }

    // MARK: - Sesión API
    func start(mode: FocusMode, minutes: Int) {
        guard !isRunning else { return }
        self.mode = mode
        self.targetMinutes = minutes
        self.secondsElapsed = 0
        self.cpmAtStart = cpm
        self.isRunning = true
        self.sessionsStarted += 1

        SessionTimer.shared.start(totalSeconds: secondsTotal) { [weak self] tick in
            self?.secondsElapsed = tick
        } onFinish: { [weak self] in
            self?.finish(success: true)
        }
    }

    func finish(success: Bool) {
        guard isRunning else { return }
        defer {
            isRunning = false
            SessionTimer.shared.cancel()
        }

        let minutesDone = Int((Double(secondsElapsed) / 60.0).rounded(.toNearestOrEven))

        var earned = Int((cpmAtStart * Double(minutesDone)) *
                         (mode == .extreme ? EconomyConfig.extremeMultiplier : 1.0))

        if !success && mode == .extreme { earned = 0 }

        walletCurrent += earned
        walletTotal   += earned

        if success {
            sessionsCompleted += 1
            if minutesDone > longestSessionMinutes {
                longestSessionMinutes = minutesDone
            }
        }
    }

    func abortNow() { finish(success: false) }
}
