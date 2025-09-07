import SwiftUI

struct AnatomyView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                // TITEL
                Text("Anatomie bei Kaninchen")
                    .font(.largeTitle).fontWeight(.bold)
                    .fontDesign(.rounded)
                    .padding(.top, 6)

                Text("Umfassender Überblick über zentrale anatomische Bereiche mit Praxishinweisen. Diese Inhalte ersetzen keine tierärztliche Beratung.")
                    .font(.footnote)
                    .fontDesign(.rounded)
                    .foregroundStyle(.secondary)
                    .padding(.bottom, 4)

                // KEY FACTS (aufklappbar)
                KeyFactsCard(facts: [
                    ("Skelett", "Sehr leicht (~7–8 % KG) → Frakturrisiko erhöht."),
                    ("Zähne", "Wachsen lebenslang – Heu/Zweige für Abrieb."),
                    ("Verdauung", "Dauerfresser; Rohfaser hält Motilität stabil."),
                    ("Atmung", "Empfindlich gegen Staub/Zugluft/Ammoniak."),
                    ("Sozial", "Partnertier & Rückzugsorte sind Grundbedürfnisse.")
                ])

                // — SKELETT —
                AnatomyCard(title: "Skelett", points: [
                    "Leichtbau (~7–8 % des Körpergewichts) → Knochenbrüche relativ häufig.",
                    "Wirbelsäule & Becken besonders schützen; Stürze/Sprünge vermeiden.",
                    "Schonendes Handling (Hinterhand stützen), keine plötzlichen Drehungen.",
                    "Umgebung rutschfest gestalten; Höhenunterschiede gering halten."
                ])

                // — MUSKULATUR & BEWEGUNG —
                AnatomyCard(title: "Muskulatur & Bewegung", points: [
                    "Starke Hinterläufe: kurze Sprints, schnelle Richtungswechsel.",
                    "Mehr Ebenen/Tunnel fördern Muskulatur & Wohlbefinden.",
                    "Tägliche freie Bewegung (kein dauerhafter Käfig).",
                    "Gelenkschonende, rutschfeste Untergründe."
                ])

                // — ZÄHNE —
                AnatomyCard(title: "Zähne (lebenslanges Wachstum)", points: [
                    "Schneide- und Backenzähne wachsen kontinuierlich.",
                    "Rohfaserreiche Kost (Heu, Zweige) für natürlichen Abrieb.",
                    "Warnzeichen: Sabbern, Futter fällt heraus, Gewichtsverlust, Tränenfluss.",
                    "Regelmäßige Checks; bei Bedarf Röntgen (Wurzeln/Tränenkanal)."
                ])

                // — VERDAUUNG —
                AnatomyCard(title: "Verdauungssystem", points: [
                    "Dauerfresser: viele kleine Mahlzeiten über den Tag verteilt.",
                    "Heu ad libitum als Basis; frisches Wasser immer verfügbar.",
                    "Caecotrophe sind normal & wichtig (Vitaminversorgung).",
                    "Futterumstellungen langsam (über Tage/Wochen).",
                    "Achtung bei Fresspause, Blähbauch, kleinen/ausbleibenden Kötteln."
                ])

                // — ATMUNG —
                AnatomyCard(title: "Atmungssystem", points: [
                    "Empfindlich gegenüber Staub/Zugluft/Ammoniak.",
                    "Staubarmes Heu; Gehege gut lüften; trockene, saubere Einstreu.",
                    "Frühe Abklärung bei Niesen, Ausfluss, Atemgeräuschen."
                ])

                // — HAUT & FELL —
                AnatomyCard(title: "Haut & Fell", points: [
                    "Dichte Unterwolle, saisonaler Fellwechsel (mehr Pflege nötig).",
                    "Feuchte Bereiche trocken halten; Pododermatitis vorbeugen.",
                    "Regelmäßig auf Parasiten, Verfilzungen, Wunden prüfen."
                ])

                // — SINNE & VERHALTEN —
                AnatomyCard(title: "Sinne & Verhalten", points: [
                    "Seitliche Augen → sehr gutes Rundumsehen (Fluchttier).",
                    "Sozial: Partnertier, Rückzugsorte, übersichtliche Reviere.",
                    "Routinen & ruhiger Umgang senken Stress.",
                    "Stressanzeichen: Ohrenlage, Körperspannung, Futterverhalten, Rückzug."
                ])

                // — FÜTTERUNG & GEWICHT —
                AnatomyCard(title: "Fütterung & Gewicht", points: [
                    "Heu als Hauptbestandteil; frisches Grün ergänzend, Leckerlis sparsam.",
                    "Gewicht regelmäßig dokumentieren; Abnahmen abklären.",
                    "Trinkschale oft besser als Nippeltränke (natürlicheres Trinken)."
                ])

                // — PFLEGE & HANDLING —
                AnatomyCard(title: "Pflege & Handling", points: [
                    "Krallen regelmäßig kontrollieren/kürzen.",
                    "Transport: rutschfeste, gepolsterte Box; zugfrei & ruhig.",
                    "Tierarzt-Checks: Zähne, Gewicht, Kot, Haut/Fell regelmäßig."
                ])

                // — ORIENTIERENDE MESSWERTE —
                FactsList(
                    title: "Orientierende Messwerte",
                    rows: [
                        ("Körpergewicht", "typ. 1,0–2,5 kg (rasseabhängig)"),
                        ("Herzfrequenz (Ruhe)", "ca. 130–325 / Min."),
                        ("Atemfrequenz (Ruhe)", "ca. 30–60 / Min."),
                        ("Körpertemperatur", "ca. 38,5–40,0 °C"),
                        ("Heuanteil Futter", "≥ 70 % der Ration"),
                        ("Bewegung", "mehrere Stunden frei täglich")
                    ]
                )

                // OPTIONAL: BILDER aus Assets (entkommentieren & Namen anpassen)
                /*
                Image("RabbitSkeleton")
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .padding(.vertical, 6)
                */

                // === Button → Pathologie (am Ende) ===
                NavigationLink("Pathologie") {
                    PathologyView() // nutzt deine bestehende PathologyView-Datei
                }
                .font(.headline)
                .fontDesign(.rounded)
                .padding()
                .frame(maxWidth: .infinity, alignment: .center)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(.secondarySystemBackground))
                )
                .padding(.top, 12)
            }
            .padding(.horizontal)
            .padding(.bottom, 24)
        }
        .navigationTitle("Anatomie")
    }
}

// MARK: - Bausteine (robust, ohne riskante System-Icons)

private struct AnatomyCard: View {
    let title: String
    let points: [String]
    @State private var open = true

    var body: some View {
        DisclosureGroup(isExpanded: $open) {
            VStack(alignment: .leading, spacing: 6) {
                ForEach(points, id: \.self) { p in
                    HStack(alignment: .top, spacing: 8) {
                        Text("•")
                        Text(p)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
            .padding(.top, 8)
        } label: {
            HStack(spacing: 8) {
                Text("📘")
                Text(title)
                    .font(.headline)
                    .fontDesign(.rounded)
            }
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

private struct KeyFactsCard: View {
    let facts: [(String, String)]
    @State private var open = false

    var body: some View {
        DisclosureGroup(isExpanded: $open) {
            VStack(alignment: .leading, spacing: 6) {
                ForEach(Array(facts.enumerated()), id: \.offset) { _, f in
                    LabeledValueRow(label: f.0, value: f.1)
                }
            }
            .padding(.top, 8)
        } label: {
            HStack(spacing: 8) {
                Text("ℹ️")
                Text("Key Facts")
                    .font(.headline)
                    .fontDesign(.rounded)
            }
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

private struct LabeledValueRow: View {
    let label: String
    let value: String
    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            Text(label + ":")
                .fontWeight(.semibold)
            Text(value)
            Spacer()
        }
        .fontDesign(.rounded)
    }
}

private struct FactsList: View {
    let title: String
    let rows: [(String, String)]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(spacing: 8) {
                Text("📋")
                Text(title)
                    .font(.headline)
                    .fontDesign(.rounded)
            }
            VStack(spacing: 8) {
                ForEach(Array(rows.enumerated()), id: \.offset) { _, row in
                    HStack(alignment: .top, spacing: 10) {
                        Text("•")
                        VStack(alignment: .leading, spacing: 2) {
                            Text(row.0)
                                .font(.subheadline)
                                .fontDesign(.rounded)
                                .fontWeight(.semibold)
                            Text(row.1)
                                .font(.footnote)
                                .fontDesign(.rounded)
                                .foregroundStyle(.secondary)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                        Spacer()
                    }
                    .padding(10)
                    .background(
                        RoundedRectangle(cornerRadius: 14)
                            .fill(Color(.tertiarySystemBackground))
                    )
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .strokeBorder(Color(.separator), lineWidth: 0.5)
                    )
                }
            }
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
    NavigationStack { AnatomyView() }
}

                        
