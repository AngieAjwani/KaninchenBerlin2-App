import SwiftUI

struct FirstAidView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                Text("First Aid – Notfallhilfe")
                    .font(.largeTitle).fontWeight(.bold)
                    .fontDesign(.rounded)
                    .padding(.top, 6)

                Text("Kurzmaßnahmen für häufige Notfälle. Diese Hinweise ersetzen keine tierärztliche Behandlung.")
                    .font(.footnote)
                    .fontDesign(.rounded)
                    .foregroundStyle(.secondary)

                AidCard(
                    title: "GI-Stase / Verdacht auf Ileus",
                    steps: [
                        "Sofort Tierarzt kontaktieren – Notfall!",
                        "Warm halten, Stress reduzieren, schonend transportieren",
                        "Kein Zwangsfüttern bei Ileus-Verdacht",
                        "Heu & Wasser anbieten (wenn kein Ileus bestätigt)"
                    ]
                )

                AidCard(
                    title: "Atemnot / starker Ausfluss",
                    steps: [
                        "Ruhe, saubere kühle Luft; Staub/Zugluft vermeiden",
                        "Tierarzt anrufen; Transportbox vorbereiten",
                        "Partnertier beruhigen, getrennt aber in Sichtweite"
                    ]
                )

                AidCard(
                    title: "Neurologische Symptome (Schiefkopf etc.)",
                    steps: [
                        "Sturzgefahr minimieren (weiche Unterlage, niedrige Kanten)",
                        "Tierarzt informieren – zeitnah vorstellen",
                        "Schonend fixieren, keine hektischen Bewegungen"
                    ]
                )

                AidCard(
                    title: "Blutung / Verletzung",
                    steps: [
                        "Ruhig bleiben, sanfter Druck mit sauberer Kompresse",
                        "Tiefe Wunden nicht selbst kleben; Tierarzt aufsuchen",
                        "Wärme halten, Schockzeichen beobachten"
                    ]
                )
            }
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
        .navigationTitle("First Aid")
    }
}

private struct AidCard: View {
    let title: String
    let steps: [String]

    @State private var open = true

    var body: some View {
        DisclosureGroup(isExpanded: $open) {
            VStack(alignment: .leading, spacing: 8) {
                ForEach(steps, id: \.self) { s in
                    HStack(alignment: .top, spacing: 10) {
                        if UIImage(systemName: "hare.fill") != nil {
                            Image(systemName: "hare.fill")
                                .imageScale(.medium)
                                .frame(width: 18)
                        } else {
                            Text("🐇").frame(width: 18)
                        }
                        Text(s)
                            .fontDesign(.rounded)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
            .padding(.top, 8)
        } label: {
            Text(title)
                .font(.headline)
                .fontDesign(.rounded)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(.secondarySystemBackground))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .strokeBorder(Color(.separator), lineWidth: 0.5)
        )
    }
}

#Preview {
    NavigationStack { FirstAidView() }
}

