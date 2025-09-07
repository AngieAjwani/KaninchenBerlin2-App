// Features/Health/HealthView.swift
import SwiftUI
import UIKit

// MARK: - Modell
struct HealthEntry: Identifiable {
    let id = UUID()
    let category: String
    let title: String
    let notes: String
    let linkLabel: String
    let link: String
}

// Praktische, stabile Links (Ratgeber & YouTube-Suchen)
private let ytKrallenSchneidenSuche = "https://www.youtube.com/results?search_query=kaninchen+krallen+schneiden"
private let ytErsteHilfeSuche      = "https://www.youtube.com/results?search_query=kaninchen+erste+hilfe"
private let ytZahnproblemeSuche    = "https://www.youtube.com/results?search_query=kaninchen+zahnprobleme"
private let ytAufgasungSuche       = "https://www.youtube.com/results?search_query=kaninchen+aufgasung+bl%C3%A4hungen"

// MARK: - Daten
let healthData: [HealthEntry] = [
    // 💉 Impfungen
    HealthEntry(category: "💉 Impfungen", title: "RHD1/2 & Myxomatose",
                notes: "Core-Impfungen; mit Tierarzt Impfplan abstimmen.",
                linkLabel: "Ratgeber: Impfungen",
                link: "https://www.kaninchenwiese.de/gesundheit/impfungen/"),
    HealthEntry(category: "💉 Impfungen", title: "Impfplan dokumentieren",
                notes: "Termine & Chargen im Impfausweis festhalten.",
                linkLabel: "Hinweis: Impfausweis",
                link: "https://www.kaninchenwiese.de/gesundheit/impfungen/#impfplan"),

    // 🦠 Parasiten & Prophylaxe
    HealthEntry(category: "🦠 Parasiten & Prophylaxe", title: "EC, Kokzidien, Milben",
                notes: "Regelmäßig auf Symptome achten; Hygienemaßnahmen.",
                linkLabel: "Ratgeber: Parasiten",
                link: "https://www.kaninchenwiese.de/gesundheit/parasiten/"),
    HealthEntry(category: "🦠 Parasiten & Prophylaxe", title: "Kotprobe & Check",
                notes: "Vor Neuzusammenführung, nach Durchfall, bei Abmagerung.",
                linkLabel: "Ratgeber: Kotproben",
                link: "https://www.kaninchenwiese.de/gesundheit/kotprobe/"),

    // 🦷 Zähne & Verdauung
    HealthEntry(category: "🦷 Zähne & Verdauung", title: "Zahnprobleme (Spitzen, Fehlstellungen)",
                notes: "Warnzeichen: Futter fällt aus dem Maul, Sabbern, Abmagerung.",
                linkLabel: "YouTube: Zahnprobleme (Suche)",
                link: ytZahnproblemeSuche),
    HealthEntry(category: "🦷 Zähne & Verdauung", title: "Aufgasung/Trägheit",
                notes: "Sofort handeln: Wärme, Bewegung, Tierarzt – Notfall!",
                linkLabel: "YouTube: Aufgasung (Suche)",
                link: ytAufgasungSuche),
    HealthEntry(category: "🦷 Zähne & Verdauung", title: "Heu als Therapie",
                notes: "Strukturreiches Heu unterstützt Zähne & Darm.",
                linkLabel: "Ratgeber: Heu",
                link: "https://www.kaninchenwiese.de/ernaehrung/grundnahrung/heu/"),

    // 🩺 Häufige Probleme
    HealthEntry(category: "🩺 Häufige Probleme", title: "Durchfall vs. Matschkot",
                notes: "Unterscheiden! Ursachen klären, Futter anpassen.",
                linkLabel: "Ratgeber: Durchfall",
                link: "https://www.kaninchenwiese.de/gesundheit/durchfall/"),
    HealthEntry(category: "🩺 Häufige Probleme", title: "Gewichtsverlust",
                notes: "Wiegen, Futterprotokoll, Zähne checken, Parasiten ausschließen.",
                linkLabel: "Ratgeber: Gewichtsverlust",
                link: "https://www.kaninchenwiese.de/gesundheit/gewicht/"),

    // 🚑 Notfälle & Erste Hilfe
    HealthEntry(category: "🚑 Notfälle & Erste Hilfe", title: "Erste-Hilfe-Set für Kaninchen",
                notes: "Wärmequelle, Spritze ohne Nadel, Elektrolyte, Telefonnummern.",
                linkLabel: "YouTube: Erste Hilfe (Suche)",
                link: ytErsteHilfeSuche),
    HealthEntry(category: "🚑 Notfälle & Erste Hilfe", title: "Krallen schneiden",
                notes: "Zu lange Krallen → Verletzungsgefahr. Ruhig, mit Lichtquelle.",
                linkLabel: "YouTube: Krallen schneiden (Suche)",
                link: ytKrallenSchneidenSuche),

    // 🧭 Vorsorge & Checks
    HealthEntry(category: "🧭 Vorsorge & Checks", title: "Body Check zuhause",
                notes: "Augen, Ohren, Zähne, Fell, Gewicht, Kot, Verhalten.",
                linkLabel: "Ratgeber: Gesundheitscheck",
                link: "https://www.kaninchenwiese.de/gesundheit/gesundheitscheck/"),
    HealthEntry(category: "🧭 Vorsorge & Checks", title: "Senior-Kaninchen",
                notes: "Häufigere Checks, weicheres Futter, sanfte Umgebung.",
                linkLabel: "Ratgeber: Senioren",
                link: "https://www.kaninchenwiese.de/gesundheit/senioren/"),

    // 📄 Dokumente / Platzhalter
    HealthEntry(category: "📄 Dokumente", title: "Impfausweis (Platzhalter)",
                notes: "Hier später eigene Eingabemaske/Ansicht verlinken.",
                linkLabel: "Beispiel: Impfplan-Info",
                link: "https://www.kaninchenwiese.de/gesundheit/impfungen/#impfplan"),
    HealthEntry(category: "📄 Dokumente", title: "Notizen (Platzhalter)",
                notes: "Symptome & Beobachtungen kurz festhalten.",
                linkLabel: "Tipp: Gesundheitsprotokoll",
                link: "https://www.kaninchenwiese.de/gesundheit/gesundheitscheck/#protokoll"),
    HealthEntry(category: "📄 Dokumente", title: "Fragebogen (Platzhalter)",
                notes: "Checkliste für den Tierarztbesuch vorbereiten.",
                linkLabel: "Tipp: Tierarztvorbereitung",
                link: "https://www.kaninchenwiese.de/gesundheit/tierarztbesuch/")
]

// MARK: - View
struct HealthView: View {
    private let categoryOrder: [String] = [
        "💉 Impfungen",
        "🦠 Parasiten & Prophylaxe",
        "🦷 Zähne & Verdauung",
        "🩺 Häufige Probleme",
        "🚑 Notfälle & Erste Hilfe",
        "🧭 Vorsorge & Checks",
        "📄 Dokumente"
    ]

    private var grouped: [(key: String, value: [HealthEntry])] {
        let dict = Dictionary(grouping: healthData, by: { $0.category })
        return categoryOrder.compactMap { cat in
            if let items = dict[cat] { return (cat, items) }
            return nil
        }
    }

    var body: some View {
        List {
            // Hinweis-Karte
            Section {
                Text("Diese Inhalte ersetzen keine tierärztliche Beratung. Bei Notfallzeichen oder Unsicherheit bitte sofort eine Praxis kontaktieren.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .padding(8)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(RoundedRectangle(cornerRadius: 12).fill(Color(.secondarySystemBackground)))
            }

            // 🔗 Schnellzugriff auf Unter-Views (mit robusten Icons)
            Section(header: Text("Zusatz")) {
                NavigationLink { BachFlowersView() } label: {
                    Label {
                        Text("Bachblüten (A–W)")
                    } icon: {
                        SFSymbolOrEmoji(systemName: "flower.fill", fallback: "🌸")
                    }
                }
                NavigationLink { AnatomyView() } label: {
                    Label {
                        Text("Anatomie")
                    } icon: {
                        SFSymbolOrEmoji(systemName: "figure.anatomy", fallback: "🩻")
                    }
                }
                NavigationLink { FirstAidView() } label: {
                    Label {
                        Text("Erste Hilfe")
                    } icon: {
                        SFSymbolOrEmoji(systemName: "cross.case.fill", fallback: "🚑")
                    }
                }
                NavigationLink { PathologyView() } label: {
                    Label {
                        Text("Pathologie")
                    } icon: {
                        // Falls „bandage.fill“ nicht verfügbar: Emoji-Fallback
                        SFSymbolOrEmoji(systemName: "bandage.fill", fallback: "🧪")
                    }
                }
            }

            // Hauptinhalte
            ForEach(grouped, id: \.0) { section in
                DisclosureGroup {
                    ForEach(section.1) { item in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(item.title)
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .lineLimit(2)
                                .truncationMode(.tail)

                            Text(item.notes)
                                .font(.footnote)
                                .foregroundColor(.secondary)
                                .lineLimit(3)

                            if !item.link.isEmpty, let url = URL(string: item.link) {
                                Link(item.linkLabel, destination: url)
                                    .font(.footnote)
                            }
                        }
                        .padding(.vertical, 6)
                    }
                } label: {
                    Text(section.0)
                        .font(.headline)
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Gesundheit")
    }
}

// MARK: - Hilfs-View: SF-Symbol mit Emoji-Fallback
private struct SFSymbolOrEmoji: View {
    let systemName: String
    let fallback: String
    var body: some View {
        if UIImage(systemName: systemName) != nil {
            Image(systemName: systemName)
        } else {
            Text(fallback)
        }
    }
}

#Preview { NavigationStack { HealthView() } }

