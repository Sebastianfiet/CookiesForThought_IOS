import Foundation

final class SessionTimer {
    static let shared = SessionTimer()
    private init() {}

    private var timer: Timer?
    private var elapsed: Int = 0
    private var total: Int = 0
    private var onTick: ((Int) -> Void)?
    private var onFinish: (() -> Void)?

    func start(totalSeconds: Int,
               onTick: @escaping (Int) -> Void,
               onFinish: @escaping () -> Void) {
        cancel()
        self.total = totalSeconds
        self.elapsed = 0
        self.onTick = onTick
        self.onFinish = onFinish

        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            guard let self else { return }
            self.elapsed += 1
            self.onTick?(self.elapsed)
            if self.elapsed >= self.total {
                self.onFinish?()
                self.cancel()
            }
        }
        RunLoop.main.add(timer!, forMode: .common)
    }

    func cancel() {
        timer?.invalidate()
        timer = nil
        onTick = nil
        onFinish = nil
        elapsed = 0
        total = 0
    }
}
