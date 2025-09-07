import SwiftUI

struct VetFormView: View {
    @State private var reason: String = ""
    @State private var sinceDays: Int = 0
    @State private var appetiteLow: Bool = false
    @State private var stoolLess: Bool = false
    @State private var painSigns: Bool = false
    @State private var notes: String = ""

    var body: some View {
        Form {
            Section("Anlass") {
                TextField("z. B. Zahnprobleme, Verdauung …", text: $reason)
                Stepper("seit \(sinceDays) Tag(en)", value: $sinceDays, in: 0...30)
            }

            Section("Beobachtungen") {
                Toggle("Frisst schlechter", isOn: $appetiteLow)
                Toggle("Weniger Kotkügelchen", isOn: $stoolLess)
                Toggle("Schmerzanzeichen", isOn: $painSigns)
            }

            Section("Notizen") {
                TextField("Freitext", text: $notes, axis: .vertical)
                    .lineLimit(3...8)
            }

            Section {
                Button("PDF-Export (bald)") { }
                    .disabled(true)
            }
        }
        .navigationTitle("Tierarzt-Fragebogen")
    }
}

#Preview {
    NavigationStack { VetFormView() }
}


