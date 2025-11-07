import SwiftUI

struct TipsView: View {
    @EnvironmentObject var app: AppState
    @State private var showConc = false
    @State private var showTime = false

    private func unlockedCount(for category: TipCategory) -> Int {
        app.tips.filter { $0.category == category && app.isTipUnlocked($0) }.count
    }
    private func unlocked(_ tip: Tip) -> Bool { app.isTipUnlocked(tip) }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                TipCategoryCard(
                    title: "Técnicas de concentración",
                    subtitle: "Estrategias para entrenar la mente y reducir distracciones.",
                    icon: "brain.head.profile",
                    progress: "\(unlockedCount(for: .concentration)) / 10 tips",
                    onTap: { showConc = true }
                )

                TipCategoryCard(
                    title: "Manejo del tiempo",
                    subtitle: "Organiza actividades y prioriza mejor.",
                    icon: "timer",
                    progress: "\(unlockedCount(for: .time)) / 10 tips",
                    onTap: { showTime = true }
                )
            }
            .padding()
        }
        .sheet(isPresented: $showConc) {
            TipsListSheet(
                title: "Tips de concentración",
                items: app.tips.filter { $0.category == .concentration },
                unlocked: { tip in app.isTipUnlocked(tip) }
            )
        }
        .sheet(isPresented: $showTime) {
            TipsListSheet(
                title: "Tips de manejo del tiempo",
                items: app.tips.filter { $0.category == .time },
                unlocked: { tip in app.isTipUnlocked(tip) }
            )
        }
        .navigationTitle("Tips")
    }
}

private struct TipCategoryCard: View {
    let title: String
    let subtitle: String
    let icon: String
    let progress: String
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .imageScale(.large)
                    .frame(width: 28, height: 28)

                VStack(alignment: .leading, spacing: 2) {
                    Text(title).font(.headline).bold()
                    Text(subtitle).font(.subheadline).foregroundStyle(.secondary)
                    Text(progress).font(.caption).foregroundStyle(.secondary)
                }

                Spacer(minLength: 12)
                Image(systemName: "chevron.right")
                    .imageScale(.small)
                    .foregroundStyle(.secondary)
            }
            .padding()
            .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 16))
        }
        .buttonStyle(.plain)
    }
}
