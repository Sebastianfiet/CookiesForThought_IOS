import SwiftUI

struct ConfigView: View {
    @EnvironmentObject var app: AppState
    @State private var showCredits = false

    // versión leída del Info.plist con respaldo
    private var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0.2"
    }

    var body: some View {
        NavigationStack {
            List {
                Section {
                    Toggle(isOn: $app.soundEnabled) {
                        Label("Sonido al completar",
                              systemImage: "speaker.wave.2.fill")
                    }
                    .tint(.accentColor)

                    Toggle(isOn: $app.vibrateEnabled) {
                        Label("Vibrar al completar",
                              systemImage: "iphone.gen3.radiowaves.left.and.right")
                    }
                    .tint(.accentColor)
                } header: {
                    Text("Preferencias")
                } footer: {
                    VStack(alignment: .leading, spacing: 6) {
                        HStack(spacing: 8) {
                            Image(systemName: "checkmark.circle.fill")
                            Text("Activa avisos sutiles al finalizar una sesión.")
                        }
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                    }
                    .padding(.top, 2)
                }

                Section {
                    NavigationLink {
                        CreditsView()
                    } label: {
                        Label("Créditos", systemImage: "info.circle")
                    }
                } header: {
                    Text("Acerca de")
                } footer: {
                    HStack {
                        Label("Versión", systemImage: "number.circle")
                        Spacer()
                        Text(appVersion)
                    }
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Config")
            .toolbar {
                // Ícono ⓘ SOLO en Config; abre Créditos como hoja
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showCredits = true
                    } label: {
                        Image(systemName: "info.circle")
                    }
                    .accessibilityLabel("Créditos")
                }
            }
            .sheet(isPresented: $showCredits) {
                NavigationStack { CreditsView() }
            }
        }
    }
}
