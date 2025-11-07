import SwiftUI

struct HomeView: View {
    @ObservedObject var app = AppState.shared
    @State private var minutes: Double = 25 // UI local para el slider

    var body: some View {
        NavigationView {
            content
                .navigationTitle("Cookies For Thought")
                .toolbar {
                    // El botón de “ⓘ” solo lo pondremos en Config como acordamos
                }
        }
        .onAppear {
            minutes = Double(app.targetMinutes)
        }
    }

    @ViewBuilder
    private var content: some View {
        if !app.isRunning {
            VStack(spacing: 28) {
                // Totales + CPM
                VStack(spacing: 6) {
                    Text("\(app.walletCurrent) galletas")
                        .font(.largeTitle).bold()
                    Text(String(format: "%.2f galletas/min", app.cpm))
                        .foregroundColor(.secondary)
                }
                .padding(.top, 12)

                // Galleta central
                Text("🍪")
                    .font(.system(size: 96))
                    .padding(.top, 12)

                Text("¡Las galletas te esperan!\n¿Cómo planeas concentrarte hoy?")
                    .multilineTextAlignment(.center)
                    .foregroundColor(.secondary)

                // Slider 5..180
                VStack(spacing: 8) {
                    Text("Duración (min)").font(.headline)
                    Slider(value: $minutes, in: 5...180, step: 1)
                    Text("\(Int(minutes)) min").font(.subheadline)
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal)

                // Botones Normal / Extremo
                VStack(spacing: 12) {
                    Button {
                        app.start(mode: .normal, minutes: Int(minutes))
                    } label: {
                        Text("Concentración normal")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)

                    Button {
                        app.start(mode: .extreme, minutes: Int(minutes))
                    } label: {
                        Text("Concentración extrema")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)
                }
                .padding(.horizontal)

                Spacer(minLength: 0)
            }
            .padding(.bottom, 8)
        } else {
            // Pantalla durante sesión
            VStack(spacing: 18) {
                Text("Modo: \(app.mode == .extreme ? "Extremo" : "Normal")")
                    .font(.headline)

                // Anillo de progreso
                ProgressView(value: app.progress)
                    .progressViewStyle(.circular)
                    .scaleEffect(2.0)
                    .padding(.vertical, 8)

                // Tiempo restante
                let left = max(app.secondsTotal - app.secondsElapsed, 0)
                let mm = left / 60
                let ss = left % 60
                Text(String(format: "%02d:%02d", mm, ss))
                    .font(.system(size: 34, weight: .bold, design: .rounded))

                // Info
                Text("CPM al inicio: \(String(format: "%.2f", app.cpmAtStart))")
                    .foregroundColor(.secondary)

                HStack(spacing: 12) {
                    Button {
                        // Terminar ahora
                        app.abortNow()
                    } label: {
                        Text("Terminar ahora")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.bordered)

                    Button {
                        // Completar (si decides permitir un “terminar ya y contar”)
                        app.finish(success: true)
                    } label: {
                        Text("Completar")
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding(.horizontal)

                Spacer()
            }
            .padding(.top, 12)
        }
    }
}
