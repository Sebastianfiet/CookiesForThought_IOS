import SwiftUI

struct TipsListSheet: View {
    let title: String
    let items: [Tip]
    let unlocked: (Tip) -> Bool
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List(items) { tip in
                HStack(alignment: .top, spacing: 12) {
                    Image(systemName: unlocked(tip) ? "checkmark.seal.fill" : "lock.fill")
                        .imageScale(.medium)
                        .foregroundStyle(unlocked(tip) ? .green : .secondary)

                    Text(tip.text)
                        .foregroundStyle(unlocked(tip) ? .primary : .secondary)
                }
                .padding(.vertical, 4)
            }
            .navigationTitle(title)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Cerrar") { dismiss() }
                }
            }
        }
        .presentationDetents([.medium, .large])
    }
}
