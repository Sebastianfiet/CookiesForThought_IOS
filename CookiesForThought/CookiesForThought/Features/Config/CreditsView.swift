import SwiftUI

struct CreditsView: View {
    // Datos “tipo Android”; ajusta si deseas
    private let releaseDate = "6 de octubre de 2025"
    private let osRequired  = "iOS 16.0 o posterior"
    private var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0.2"
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                // Descripción
                InfoCard(icon: "text.book.closed.fill", title: "Descripción") {
                    Text("""
Cookies For Thought es una app de enfoque que convierte tus minutos de \
concentración en recompensas. Elige un modo de concentración y gana \
galletas que reflejan tu constancia. Incluye tienda de mejoras, \
consejos prácticos y estadísticas de progreso.
""")
                }

                // Creadores
                InfoCard(icon: "person.2.fill", title: "Creadores") {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack(spacing: 10) {
                            Image(systemName: "person.crop.circle.fill")
                            Text("Sebastián Belalcázar Vivas")
                        }
                        HStack(spacing: 10) {
                            Image(systemName: "person.crop.circle.fill")
                            Text("Yulieth Gabriela Jaramillo Yela")
                        }
                    }
                }

                // Información de la app
                InfoCard(icon: "gearshape.2.fill", title: "Información de la aplicación") {
                    VStack(alignment: .leading, spacing: 10) {
                        Row(icon: "iphone",  title: "SO requerido", value: osRequired)
                        Row(icon: "calendar", title: "Fecha de lanzamiento", value: releaseDate)
                        Row(icon: "number.circle", title: "Versión", value: appVersion)
                    }
                }

                // Footer copyright
                Text("© \(Calendar.current.component(.year, from: Date())) Cookies For Thought")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .padding(.top, 8)
            }
            .padding(16)
        }
        .navigationTitle("Créditos")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(.systemGroupedBackground))
    }

    // MARK: - Subvistas

    private struct InfoCard<Content: View>: View {
        let icon: String
        let title: String
        @ViewBuilder var content: Content

        var body: some View {
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 10) {
                    Image(systemName: icon)
                        .imageScale(.large)
                        .font(.title3)
                    Text(title).font(.headline)
                }
                content.font(.body)
            }
            .padding(16)
            .background(.thinMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            .shadow(color: .black.opacity(0.08), radius: 10, y: 4)
        }
    }

    private struct Row: View {
        let icon: String
        let title: String
        let value: String

        var body: some View {
            HStack {
                Label(title, systemImage: icon)
                Spacer()
                Text(value)
                    .fontWeight(.semibold)
                    .foregroundStyle(.secondary)
            }
        }
    }
}
