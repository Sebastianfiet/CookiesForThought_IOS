import SwiftUI

struct StoreView: View {
    @EnvironmentObject var app: AppState

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 12) {

                // Encabezado: usa specifier (evita CVarArg/BindingSubject)
                HStack(spacing: 8) {
                    Text("CPM total: \(app.cpm, specifier: "%.2f")")
                    Text("Cookies: \(app.walletCurrent.abbrev)")
                }
                .font(.caption)
                .foregroundStyle(.secondary)
                .padding(.horizontal)

                // Lista de edificios
                List {
                    ForEach(app.buildings) { b in
                        BuildingRow(b: b, onBuy: { app.buy(b) })
                            .listRowSeparator(.hidden)
                    }
                }
                .listStyle(.plain)
            }
            .navigationTitle("Tienda")
        }
    }
}

private struct BuildingRow: View {
    @EnvironmentObject var app: AppState
    let b: Building
    var onBuy: () -> Void = {}

    var body: some View {
        // FIX 2: pasar gamma
        let price = b.nextCost(gamma: EconomyConfig.priceGamma)
        let affordable = app.walletCurrent >= price

        HStack(spacing: 12) {
            Image(systemName: iconForBuilding(b.name))
                .resizable()
                .scaledToFit()
                .frame(width: 28, height: 28)

            VStack(alignment: .leading, spacing: 2) {
                Text("\(b.name) — Owned: \(b.owned)")
                    .font(.subheadline.weight(.semibold))
                Text("Aporta: \(b.cpm.abbrev) CPM  •  Coste: \(price.abbrev)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer(minLength: 12)

            Button("Comprar", action: onBuy)
                .buttonStyle(.borderedProminent)
                .tint(.accentColor)
                .disabled(!affordable)
        }
        .padding(.vertical, 6)
    }
}

// Íconos SF Symbols (ajústalos si quieres)
private func iconForBuilding(_ name: String) -> String {
    switch name.lowercased() {
    case "cursor":  return "hand.point.up"
    case "mina":    return "diamond"
    case "fábrica", "fabrica": return "gearshape.2"
    case "templo":  return "building.columns"
    case "granja":  return "leaf"
    case "banco":   return "banknote"
    default:        return "gearshape"
    }
}
