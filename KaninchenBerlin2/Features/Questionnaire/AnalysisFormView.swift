import SwiftUI

struct AnalysisFormView: View {
    // 🐇 Tierdaten
    @State private var petName = ""
    @State private var breed = ""
    @State private var color = ""
    @State private var sexIsMale = true
    @State private var neutered = false
    @State private var birthDate = Calendar.current.date(byAdding: .year, value: -3, to: .now) ?? .now

    // 🏡 Haltung
    @State private var housingType: String = ""      // Wohnung / Balkon / Garten / Außen
    @State private var enclosureSize: String = ""    // m²
    @State private var groupCount: Int = 1
    @State private var freeRunHours: Double = 0      // h/Tag

    // 🥬 Ernährung
    @State private var hayAlways = true
    @State private var freshFoodDaily = true
    @State private var pellets = false
    @State private var waterBottle = false
    @State private var favGreens = ""                // Lieblingsgrün

    // 🦷/🩺 Gesundheit & Verlauf
    @State private var reason = ""                   // Anlass
    @State private var sinceDays = 0
    @State private var medNow = ""
    @State private var pastIssues = ""               // Vorerkrankungen/OPs
    @State private var appetiteLow = false
    @State private var stoolLess = false
    @State private var painSigns = false
    @State private var lethargic = false
    @State private var drinkingMore = false

    // ⚖️ Verhalten
    @State private var tame = true
    @State private var shy = false
    @State private var dominant = false
    @State private var territorial = false
    @State private var playful = true
    @State private var reactsToVisitors = "versteckt sich" // Auswahl

    // 📋 Problem & Notizen
    @State private var problemDesc = ""
    @State private var notes = ""

    private var ageText: String {
        let c = Calendar.current.dateComponents([.year, .month], from: birthDate, to: .now)
        let y = c.year ?? 0, m = abs(c.month ?? 0)
        return y > 0 ? "\(y) J \(m) M" : "\(m) Monate"
    }

    var body: some View {
        Form {
            // 🐇 Tier
            Section("🐇 Tier") {
                TextField("Name", text: $petName)
                TextField("Rasse / Typ", text: $breed)
                TextField("Farbe", text: $color)
                Toggle("männlich (♂)", isOn: $sexIsMale)
                Toggle("kastriert", isOn: $neutered)
                DatePicker("Geburtsdatum", selection: $birthDate, displayedComponents: .date)
                HStack {
                    Label("Alter", systemImage: "calendar")
                    Spacer()
                    Text(ageText).foregroundStyle(.secondary)
                }
            }

            // 🏡 Haltung
            Section("🏡 Haltung") {
                TextField("Haltungsart (Wohnung/Balkon/Garten/Außen)", text: $housingType)
                TextField("Gehegegröße (m²)", text: $enclosureSize)
                    .keyboardType(.decimalPad)
                Stepper("Gruppengröße: \(groupCount)", value: $groupCount, in: 1...10)
                Stepper("Freilauf: \(Int(freeRunHours)) h / Tag", value: $freeRunHours, in: 0...24, step: 1)
            }

            // 🥬 Ernährung
            Section("🥬 Ernährung") {
                Toggle("Heu immer verfügbar", isOn: $hayAlways)
                Toggle("Täglich Frischfutter", isOn: $freshFoodDaily)
                Toggle("Pellets/Trockenfutter gegeben", isOn: $pellets)
                Toggle("Wasser über Flasche (statt Napf)", isOn: $waterBottle)
                TextField("Lieblingsgrün (z. B. Wiese, Kräuter)", text: $favGreens)
            }

            // 🦷 Gesundheit & Verlauf
            Section("🩺 Anlass & Verlauf") {
                TextField("Anlass (z. B. Zahnprobleme, Verdauung …)", text: $reason)
                Stepper("seit \(sinceDays) Tag(en)", value: $sinceDays, in: 0...90)
            }
            Section("🦷/🩺 Beobachtungen") {
                Toggle("Frisst schlechter", isOn: $appetiteLow)
                Toggle("Weniger Kotkügelchen", isOn: $stoolLess)
                Toggle("Schmerzanzeichen", isOn: $painSigns)
                Toggle("Apathisch / ruhiger", isOn: $lethargic)
                Toggle("Trinkt deutlich mehr", isOn: $drinkingMore)
            }
            Section("Medikamente & Vorgeschichte") {
                TextField("Aktuelle Medikamente / Dosierung", text: $medNow, axis: .vertical).lineLimit(1...4)
                TextField("Vorerkrankungen / OPs", text: $pastIssues, axis: .vertical).lineLimit(1...4)
            }

            // ⚖️ Verhalten
            Section("⚖️ Verhalten") {
                Toggle("Zutraulich", isOn: $tame)
                Toggle("Schüchtern/ängstlich", isOn: $shy)
                Toggle("Dominant", isOn: $dominant)
                Toggle("Revierverhalten", isOn: $territorial)
                Toggle("Verspielt/aktiv", isOn: $playful)
                Picker("Reaktion bei Besuch", selection: $reactsToVisitors) {
                    Text("versteckt sich").tag("versteckt sich")
                    Text("neugierig").tag("neugierig")
                    Text("ängstlich").tag("ängstlich")
                }
            }

            // 📋 Problem & Notizen
            Section("📋 Problem-Beschreibung") {
                TextField("Bitte beschreiben Sie das Problem möglichst genau …", text: $problemDesc, axis: .vertical)
                    .lineLimit(3...8)
            }
            Section("Notizen") {
                TextField("Weitere Beobachtungen", text: $notes, axis: .vertical)
                    .lineLimit(3...8)
            }

            // Export (Platzhalter)
            Section {
                Button {
                    // TODO: PDF-Export später ergänzen
                } label: {
                    Label("PDF-Export (bald)", systemImage: "doc.richtext")
                }
                .disabled(true)
            }
        }
        .navigationTitle("Analysebogen Kaninchen")
    }
}

#Preview {
    NavigationStack { AnalysisFormView() }
}

