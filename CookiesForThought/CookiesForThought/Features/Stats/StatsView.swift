import SwiftUI

private enum StatsTab: String, CaseIterable, Identifiable {
    case metrics = "Estadísticas"
    case achievements = "Logros"
    var id: String { rawValue }
}

struct StatsView: View {
    @EnvironmentObject var app: AppState
    @State private var tab: StatsTab = .metrics

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {
                Picker("", selection: $tab) {
                    ForEach(StatsTab.allCases) { t in
                        Text(t.rawValue).tag(t)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal, 16)
                .padding(.top, 10)

                ScrollView {
                    switch tab {
                    case .metrics:
                        metricsSection
                    case .achievements:
                        achievementsSection
                    }
                }
                .scrollIndicators(.hidden)
            }
            .navigationTitle("Stats & Achievements")
        }
    }

    // MARK: - MÉTRICAS (igual que antes, con tarjeta)
    private var metricsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            StatGroupCard {
                StatRow(
                    title: "Cookies actuales",
                    subtitle: "Disponible ahora",
                    value: app.walletCurrent.abbrev,
                    symbol: "tray.full.fill",
                    tint: .orange
                )
                Divider().padding(.horizontal, 16)

                StatRow(
                    title: "Cookies totales",
                    subtitle: "Acumuladas desde el inicio",
                    value: app.walletTotal.abbrev,
                    symbol: "archivebox.fill",
                    tint: .blue
                )
                Divider().padding(.horizontal, 16)

                StatRow(
                    title: "CPM total",
                    subtitle: "Cookies por minuto",
                    value: String(format: "%.2f", app.cpm),
                    symbol: "speedometer",
                    tint: .green
                )
                Divider().padding(.horizontal, 16)

                StatRow(
                    title: "Sesiones",
                    subtitle: "Iniciadas",
                    value: "\(app.sessionsStarted)",
                    symbol: "clock.badge.checkmark",
                    tint: .purple
                )
                Divider().padding(.horizontal, 16)

                StatRow(
                    title: "Completadas",
                    subtitle: "Finalizadas con éxito",
                    value: "\(app.sessionsCompleted)",
                    symbol: "checkmark.circle.fill",
                    tint: .teal
                )
                Divider().padding(.horizontal, 16)

                StatRow(
                    title: "Sesión más larga",
                    subtitle: "Minutos",
                    value: "\(app.longestSessionMinutes) min",
                    symbol: "timer",
                    tint: .pink
                )
            }
            .padding(.horizontal, 16)
            .padding(.top, 6)
            .padding(.bottom, 24)
        }
    }

    // MARK: - LOGROS
    private var achievementsSection: some View {
        LazyVStack(spacing: 12) {
            ForEach(SeedData.achievements) { ach in
                let p = ach.progress(in: app)
                AchievementRow(
                    title: ach.title,
                    detail: ach.detail,
                    current: p.current,
                    target: p.target,
                    unlocked: p.unlocked
                )
                .padding(.horizontal, 16)
            }
        }
        .padding(.top, 6)
        .padding(.bottom, 24)
    }
}

// MARK: - UI helpers compartidos

private struct StatGroupCard<Content: View>: View {
    @ViewBuilder var content: Content
    var body: some View {
        VStack(spacing: 0) { content }
            .padding(.vertical, 8)
            .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(Color.primary.opacity(0.08), lineWidth: 1)
            )
            .shadow(color: .black.opacity(0.04), radius: 12, x: 0, y: 6)
    }
}

private struct StatRow: View {
    let title: String
    let subtitle: String?
    let value: String
    let symbol: String
    let tint: Color

    var body: some View {
        HStack(spacing: 12) {
            ZStack {
                Circle().fill(tint.opacity(0.15))
                Image(systemName: symbol)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(tint)
            }
            .frame(width: 36, height: 36)

            VStack(alignment: .leading, spacing: 2) {
                Text(title).font(.headline)
                if let subtitle {
                    Text(subtitle).font(.caption).foregroundStyle(.secondary)
                }
            }

            Spacer(minLength: 12)

            Text(value)
                .font(.title3.monospacedDigit().bold())
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
    }
}

private struct AchievementRow: View {
    let title: String
    let detail: String
    let current: Int64
    let target: Int64
    let unlocked: Bool

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            ZStack {
                Circle().fill((unlocked ? Color.green : Color.secondary).opacity(0.15))
                Image(systemName: unlocked ? "checkmark.seal.fill" : "lock.fill")
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(unlocked ? .green : .secondary)
            }
            .frame(width: 36, height: 36)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .foregroundStyle(unlocked ? .primary : .secondary)

                Text(detail)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                // Progreso
                ProgressView(value: min(Double(current) / Double(max(target, 1)), 1.0))
                    .progressViewStyle(.linear)
                    .tint(unlocked ? .green : .blue)
                    .padding(.top, 4)

                Text("\(current.abbrev) / \(target.abbrev)")
                    .font(.caption.monospacedDigit())
                    .foregroundStyle(unlocked ? .green : .secondary)
            }

            Spacer(minLength: 12)
        }
        .padding(12)
        .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(Color.primary.opacity(0.06), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.03), radius: 8, x: 0, y: 4)
    }
}
