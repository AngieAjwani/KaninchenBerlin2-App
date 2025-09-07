//
//  NutritionView.swift
//  KaninchenBerlin2
//
//  Created by Angie Ajwani on 07.09.25.
//


import SwiftUI

struct NutritionView: View {

    // Einfache Datenstruktur nur für diese View
    private struct Entry: Identifiable {
        let id = UUID()
        let category: String
        let title: String
        let notes: String
        let linkLabel: String
        let link: String
    }

    // Reihenfolge der Abschnitte
    private let order: [String] = [
        "🍃 Heu (Hauptfutter)",
        "🌿 Frischfutter: Kräuter & Blattgrün",
        "🥕 Gemüse (in Maßen)",
        "🍎 Obst (selten/Leckerli)",
        "🌳 Zweige & Äste",
        "💧 Wasser",
        "➕ Ergänzungen (optional)",
        "⛔️ Tabu / No-Go",
        "📦 Bezugsquellen (DE/AT/CH & Amazon)",
        "📚 Weiterführende Quellen",
        "▶️ YouTube-Suchen (Auswahl)"
    ]

    // Inhalte mit seriösen Quellen + Shops (DE/AT/CH) + Amazon + YouTube-Suchen
    private let data: [Entry] = [

        // HEU
        .init(category: "🍃 Heu (Hauptfutter)",
              title: "Wiesenheu ad libitum",
              notes: "Heu ständig verfügbar; wichtig für Zahnabrieb & stabile Verdauung.",
              linkLabel: "Ratgeber: Heu (Kaninchenwiese)",
              link: "https://kaninchenwiese.de/ernaehrung/futtermittel/heu/"),
        .init(category: "🍃 Heu (Hauptfutter)",
              title: "Heu ist Ergänzung – Frischfutter bleibt Basis",
              notes: "Heu ist wichtig, aber Frischfutter bildet den Kern der Ernährung.",
              linkLabel: "Hintergrund: Hauptnahrung Heu? (Kaninchenwiese)",
              link: "https://kaninchenwiese.de/ernaehrung/grundlagen/hauptnahrung-heu/"),

        // FRISCHFUTTER
        .init(category: "🌿 Frischfutter: Kräuter & Blattgrün",
              title: "Kräutermix & Vielfalt",
              notes: "Petersilie, Dill, Koriander, Basilikum; langsam anfüttern, abwechslungsreich.",
              linkLabel: "Geeignetes Frischfutter (Übersicht)",
              link: "https://kaninchenwiese.de/ernaehrung/geeignetes/"),
        .init(category: "🌿 Frischfutter: Kräuter & Blattgrün",
              title: "Wiesenkräuter",
              notes: "Löwenzahn, Spitz-/Breitwegerich – nur von unbehandelten Flächen.",
              linkLabel: "Wildpflanzen-Liste",
              link: "https://kaninchenwiese.de/ernaehrung/geeignetes/wildpflanzen/"),

        // GEMÜSE
        .init(category: "🥕 Gemüse (in Maßen)",
              title: "Karotte, Fenchel, Sellerie",
              notes: "Als Teil einer bunten Mischung; monotone Möhrenfütterung vermeiden.",
              linkLabel: "Gemüse-Übersicht",
              link: "https://kaninchenwiese.de/ernaehrung/geeignetes/gemuese/"),
        .init(category: "🥕 Gemüse (in Maßen)",
              title: "Blättergemüse & Kohl",
              notes: "Kohlrabiblätter, Endivie, Romana, Brokkoliblätter – sensibel? Langsam steigern.",
              linkLabel: "Hintergründe & Mengen",
              link: "https://kaninchenwiese.de/ernaehrung/hintergruende/"),

        // OBST
        .init(category: "🍎 Obst (selten/Leckerli)",
              title: "Apfel, Beeren (winzige Portionen)",
              notes: "Zuckerreich → nur selten als Belohnung, nicht täglich.",
              linkLabel: "Ungeeignetes & Einschränkungen",
              link: "https://kaninchenwiese.de/ernaehrung/ungeeignetes/"),

        // ZWEIGE
        .init(category: "🌳 Zweige & Äste",
              title: "Apfel-, Birnen-, Haselnusszweige",
              notes: "Unbehandelt; fördern Zahnabrieb & Beschäftigung.",
              linkLabel: "Äste & Zweige – geeignet",
              link: "https://kaninchenwiese.de/ernaehrung/geeignetes/aeste-zweige/"),
        .init(category: "🌳 Zweige & Äste",
              title: "Weide, Birke",
              notes: "Frisch oder getrocknet regelmäßig anbieten.",
              linkLabel: "Beispiele & Hinweise",
              link: "https://kaninchenwiese.de/ernaehrung/geeignetes/aeste-zweige/"),

        // WASSER
        .init(category: "💧 Wasser",
              title: "Schale statt Nippel",
              notes: "Breiter, schwerer Napf; täglich frisch.",
              linkLabel: "Trinkhinweise (Tierschutzbund, PDF)",
              link: "https://www.tierschutzbund.de/fileadmin/Seiten/tierschutzbund.de/Downloads/Broschueren/Broschuere_Die_Haltung_von_Zwergkaninchen.pdf"),

        // ERGÄNZUNGEN
        .init(category: "➕ Ergänzungen (optional)",
              title: "Trockenkraut-/Blütenmix",
              notes: "Nur Beigabe; kein Ersatz für Frischfutter; Qualität beachten.",
              linkLabel: "Kräuter/Blüten – Überblick",
              link: "https://kaninchenwiese.de/ernaehrung/geeignetes/kraeuter/"),
        .init(category: "➕ Ergänzungen (optional)",
              title: "Saaten (sehr sparsam)",
              notes: "Energie- & fettreich; nur gezielt in Mini-Mengen.",
              linkLabel: "Ernährungs-Hintergründe",
              link: "https://kaninchenwiese.de/ernaehrung/hintergruende/"),

        // TABU
        .init(category: "⛔️ Tabu / No-Go",
              title: "Trockenfutter, Brot, Zuckerzeug",
              notes: "Belastet Zähne & Darm; fördert Fehlgärungen.",
              linkLabel: "Warum kein Trockenfutter?",
              link: "https://kaninchenwiese.de/ernaehrung/grundnahrung/trockenfutter/"),
        .init(category: "⛔️ Tabu / No-Go",
              title: "Milchprodukte, Fleisch, Fertigsnacks",
              notes: "Für Kaninchen ungeeignet.",
              linkLabel: "Ungeeignetes – Übersicht",
              link: "https://kaninchenwiese.de/ernaehrung/ungeeignetes/"),

        // BEZUGSQUELLEN (DE/AT/CH & Amazon)
        .init(category: "📦 Bezugsquellen (DE/AT/CH & Amazon)",
              title: "Zooplus (DE)",
              notes: "Große Auswahl Heu/Kräuter; Versand in DE.",
              linkLabel: "Zooplus – Heu/Kaninchen",
              link: "https://www.zooplus.de/shop/nager_kleintiere/heu_streu/kaninchen"),
        .init(category: "📦 Bezugsquellen (DE/AT/CH & Amazon)",
              title: "Zooplus (CH)",
              notes: "CH-Shop & Versand.",
              linkLabel: "Zooplus.ch – Heu",
              link: "https://www.zooplus.ch/shop/nager_kleintiere/heu_streu/heu"),
        .init(category: "📦 Bezugsquellen (DE/AT/CH & Amazon)",
              title: "Zooplus (AT)",
              notes: "AT-Shop & Versand.",
              linkLabel: "Zooplus.at – Heu & Streu",
              link: "https://www.zooplus.at/shop/weitere_tiere/kleintier/heu_streu?p=2"),
        .init(category: "📦 Bezugsquellen (DE/AT/CH & Amazon)",
              title: "Fressnapf (DE)",
              notes: "Filialen + Online; viele Heusorten.",
              linkLabel: "Fressnapf – Heu",
              link: "https://www.fressnapf.de/c/kleintier/kleintierfutter/heu/"),
        .init(category: "📦 Bezugsquellen (DE/AT/CH & Amazon)",
              title: "Fressnapf (AT)",
              notes: "AT-Shop & Versand.",
              linkLabel: "Fressnapf.at – Heu",
              link: "https://www.fressnapf.at/c/kleintier/kleintierfutter/heu/"),
        .init(category: "📦 Bezugsquellen (DE/AT/CH & Amazon)",
              title: "QUALIPET (CH)",
              notes: "Schweizer Händler; Juraheu/Frischgras-Heu.",
              linkLabel: "QUALIPET – Schweizer Wiesenheu",
              link: "https://www.qualipet.ch/de/nager/futter/6681/schweizer-wiesenheu-1kg.html"),
        .init(category: "📦 Bezugsquellen (DE/AT/CH & Amazon)",
              title: "Bunny Frischgras-Heu (CH-Listing)",
              notes: "Ungespritzte Wiesen, schonende Trocknung.",
              linkLabel: "QUALIPET – Bunny Frischgras-Heu",
              link: "https://www.qualipet.ch/de/nager/futter/4511/bunny-allgaeuer-frischgras-heu.html"),
        .init(category: "📦 Bezugsquellen (DE/AT/CH & Amazon)",
              title: "Amazon – getrocknete Kräuter (Auswahl)",
              notes: "Preisvergleich & Bio-Optionen möglich.",
              linkLabel: "Amazon.de – getrocknete Kräuter Kaninchen",
              link: "https://www.amazon.de/getrocknete-kr%C3%A4uter-kaninchen/s?k=getrocknete+kr%C3%A4uter+kaninchen"),
        .init(category: "📦 Bezugsquellen (DE/AT/CH & Amazon)",
              title: "Amazon – Timothy Heu / Sticks (Auswahl)",
              notes: "Zur Ergänzung/Spiel – nicht statt Heu/Grünfutter.",
              linkLabel: "Amazon.de – Timothy Heu",
              link: "https://www.amazon.de/timothy-hay/s?k=timothy+hay"),

        // WEITERFÜHRENDE QUELLEN (fachlich)
        .init(category: "📚 Weiterführende Quellen",
              title: "TVT – Merkblatt Kaninchen (2019)",
              notes: "Tierärztliche Vereinigung für Tierschutz e. V.; fachliche Leitlinie.",
              linkLabel: "PDF (TVT)",
              link: "https://www.tierschutz-tvt.de/alle-merkblaetter-und-stellungnahmen/?did=38&download=TVT-MB_157_Heimtiere-Kaninchen_09.2019.pdf&no_cache=1"),
        .init(category: "📚 Weiterführende Quellen",
              title: "Deutscher Tierschutzbund – Zwergkaninchen (2024)",
              notes: "Broschüre mit Kapiteln zu Ernährung, Haltung, Gesundheit.",
              linkLabel: "PDF (DTSchB)",
              link: "https://www.tierschutzbund.de/fileadmin/Seiten/tierschutzbund.de/Downloads/Broschueren/Broschuere_Die_Haltung_von_Zwergkaninchen.pdf"),
        .init(category: "📚 Weiterführende Quellen",
              title: "Schweiz: BLV – Kaninchen (offiziell)",
              notes: "Infos & Recht; Pflege/Ernährung im Überblick.",
              linkLabel: "BLV – Kaninchen",
              link: "https://www.blv.admin.ch/blv/de/home/tiere/tierschutz/heim-und-wildtierhaltung/kaninchen.html"),
        .init(category: "📚 Weiterführende Quellen",
              title: "Schweizer Tierschutz STS",
              notes: "Merkblatt mit Mindestflächen & Praxisempfehlungen.",
              linkLabel: "STS-Merkblatt (PDF)",
              link: "https://tierschutz.com/app/uploads/2023/11/kaninchen.pdf"),
        .init(category: "📚 Weiterführende Quellen",
              title: "Österreich: Tierschutzombudsstelle Wien",
              notes: "Orientierung zu Haltung/Ernährung (Merkblatt).",
              linkLabel: "TOW – Merkblatt (PDF)",
              link: "https://www.tieranwalt.at/fxdata/tieranwalt/prod/media/files/2023/TOW-Merkblatt_Kaninchenhaltung.pdf"),

        // YOUTUBE-SUCHEN (optional)
        .init(category: "▶️ YouTube-Suchen (Auswahl)",
              title: "Heu-Qualität",
              notes: "Suchergebnisse (versch. Kanäle) – Qualität erkennen, Lagerung.",
              linkLabel: "YouTube-Suche: Heu Qualität",
              link: "https://www.youtube.com/results?search_query=kaninchen+heu+qualit%C3%A4t"),
        .init(category: "▶️ YouTube-Suchen (Auswahl)",
              title: "Frischfutter-Tipps",
              notes: "Auswahl an Guides – Mischung, Anfüttern, Beispiele.",
              linkLabel: "YouTube-Suche: Frischfutter",
              link: "https://www.youtube.com/results?search_query=kaninchen+frischfutter+tipps")
    ]

    // Gruppierung nach Kategorie in definierter Reihenfolge
    private var grouped: [(key: String, value: [Entry])] {
        let dict = Dictionary(grouping: data, by: { $0.category })
        return order.compactMap { cat in dict[cat].map { (cat, $0) } }
    }

    var body: some View {
        List {
            ForEach(grouped, id: \.key) { section in
                DisclosureGroup {
                    ForEach(section.value) { item in
                        VStack(alignment: .leading, spacing: 6) {
                            Text(item.title)
                                .font(.subheadline).fontWeight(.semibold)
                                .lineLimit(2)
                            Text(item.notes)
                                .font(.footnote).foregroundStyle(.secondary)
                            if let url = URL(string: item.link), !item.link.isEmpty {
                                HStack(spacing: 6) {
                                    Image(systemName: "link")
                                    Link(item.linkLabel, destination: url)
                                }
                                .font(.footnote)
                            }
                        }
                        .padding(.vertical, 6)
                    }
                } label: {
                    Text(section.key).font(.headline)
                }
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Ernährung")
        .navigationBarTitleDisplayMode(.inline)
    }
}
