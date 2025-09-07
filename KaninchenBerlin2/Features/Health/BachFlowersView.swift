// Features/Bachflowers/BachFlowersView.swift
import SwiftUI

// MARK: - Datenmodelle (gepräfixt, damit nichts kollidiert)
fileprivate struct BFRemedy {
    let name: String
    let icon: String      // 🌸 / 🌿 / 🌼 …
    let tagline: String
    let summary: String
    let keywords: [String]
    let forRabbits: Bool
    let forDogs: Bool
    let forCats: Bool
    let hints: [String]
}

fileprivate enum BFAnimalFilter: String, CaseIterable, Identifiable {
    case all, rabbit, dog, cat
    var id: String { rawValue }
    var title: String {
        switch self {
        case .all: return "Alle"
        case .rabbit: return "Kaninchen"
        case .dog: return "Hund"
        case .cat: return "Katze"
        }
    }
}

// MARK: - UI-Bausteine
fileprivate struct BFLabeledText: View {
    let label: String
    let text: String
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.subheadline).fontDesign(.rounded).fontWeight(.semibold)
            Text(text).fontDesign(.rounded).fixedSize(horizontal: false, vertical: true)
        }
    }
}

fileprivate struct BFLabeledBullets: View {
    let label: String
    let items: [String]
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(label)
                .font(.subheadline).fontDesign(.rounded).fontWeight(.semibold)
            VStack(alignment: .leading, spacing: 4) {
                ForEach(items, id: \.self) { t in
                    HStack(alignment: .top, spacing: 8) {
                        Text("🐇").frame(width: 18, alignment: .leading)
                        Text(t).fontDesign(.rounded).fixedSize(horizontal: false, vertical: true)
                    }
                }
            }
        }
    }
}

fileprivate struct BFRemedyRow: View {
    let remedy: BFRemedy
    let isSelected: Bool
    let toggle: () -> Void
    @State private var open = false

    var body: some View {
        DisclosureGroup(isExpanded: $open) {
            VStack(alignment: .leading, spacing: 8) {
                BFLabeledText(label: "Kurzprofil", text: remedy.summary)
                if remedy.hints.isEmpty == false {
                    BFLabeledBullets(label: "Hinweise für Tiere", items: remedy.hints)
                }
            }
            .padding(.top, 8)
        } label: {
            HStack(spacing: 12) {
                Text(remedy.icon).font(.title3)
                VStack(alignment: .leading, spacing: 2) {
                    HStack(alignment: .firstTextBaseline, spacing: 6) {
                        Text(remedy.name).font(.headline).fontDesign(.rounded)
                        if remedy.forRabbits { Text("🐇") }
                        if remedy.forDogs   { Text("🐶") }
                        if remedy.forCats   { Text("🐱") }
                    }
                    Text(remedy.tagline)
                        .font(.subheadline).fontDesign(.rounded).foregroundStyle(.secondary)
                        .lineLimit(2)
                }
                Spacer()
                Button(action: toggle) {
                    Label(isSelected ? "Trifft zu" : "Auswählen",
                          systemImage: isSelected ? "checkmark.circle.fill" : "circle")
                        .labelStyle(.iconOnly).imageScale(.large)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(isSelected ? "Trifft zu" : "Auswählen")
            }
        }
        .padding(14)
        .background(RoundedRectangle(cornerRadius: 20).fill(Color(.secondarySystemBackground)))
        .overlay(RoundedRectangle(cornerRadius: 20).strokeBorder(Color(.separator), lineWidth: 0.5))
    }
}

// MARK: - HAUPTVIEW
struct BachFlowersView: View {
    @State private var query = ""
    @State private var animal: BFAnimalFilter = .all
    @State private var selected = Set<String>() // „trifft zu“ je Remedy

    // Gruppierung A–W
    private var grouped: [(letter: String, remedies: [BFRemedy])] {
        let filtered = BFRemedies.all
            .filter { r in
                query.isEmpty
                || r.name.localizedCaseInsensitiveContains(query)
                || r.keywords.contains(where: { $0.localizedCaseInsensitiveContains(query) })
            }
            .filter { r in
                switch animal {
                case .all: return true
                case .rabbit: return r.forRabbits
                case .dog: return r.forDogs
                case .cat: return r.forCats
                }
            }
            .sorted { $0.name < $1.name }

        let dict = Dictionary(grouping: filtered) { String($0.name.prefix(1)) }
        return dict.keys.sorted().map { k in (letter: k, remedies: dict[k]!.sorted { $0.name < $1.name }) }
    }

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.green.opacity(0.18), Color.blue.opacity(0.16)],
                           startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Bachblüten – Tiere")
                        .font(.title).fontWeight(.semibold).fontDesign(.rounded).padding(.top, 6)

                    Text("Agrimony bis Willow – Kurzprofile mit Hinweisen für Kaninchen, Hunde und Katzen. Keine tierärztliche Beratung.")
                        .font(.footnote).fontDesign(.rounded).foregroundStyle(.secondary)

                    // Filter
                    VStack(spacing: 10) {
                        TextField("Suchen (z. B. Angst, Trauer …)", text: $query)
                            .textFieldStyle(.roundedBorder).fontDesign(.rounded)

                        Picker("Tier", selection: $animal) {
                            ForEach(BFAnimalFilter.allCases) { f in Text(f.title).tag(f) }
                        }
                        .pickerStyle(.segmented)
                    }

                    // Sektionen A–W
                    LazyVStack(spacing: 18, pinnedViews: [.sectionHeaders]) {
                        ForEach(grouped, id: \.letter) { group in
                            Section {
                                VStack(spacing: 12) {
                                    ForEach(group.remedies, id: \.name) { r in
                                        BFRemedyRow(
                                            remedy: r,
                                            isSelected: selected.contains(r.name),
                                            toggle: {
                                                if selected.contains(r.name) { selected.remove(r.name) }
                                                else { selected.insert(r.name) }
                                            }
                                        )
                                    }
                                }.padding(.horizontal, 2)
                            } header: {
                                HStack {
                                    Text(group.letter).font(.title3).fontWeight(.bold).fontDesign(.rounded)
                                    Spacer()
                                }
                                .padding(.horizontal, 6).padding(.vertical, 4)
                                .background(.thinMaterial)
                            }
                        }
                    }
                }
                .padding(.horizontal).padding(.bottom, 24)
            }
            .navigationTitle("Bachblüten")
        }
    }
}

// MARK: - Inhalte (Agrimony → Willow)
fileprivate enum BFRemedies {
    static let all: [BFRemedy] = [
        BFRemedy(name: "Agrimony", icon: "🌿",
                 tagline: "Kummer hinter guter Miene",
                 summary: "Für Tiere, die Unwohlsein verbergen und „lieb“ wirken, obwohl Stress/Schmerz da ist.",
                 keywords: ["verbergen","kummer","ruhe"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Bei Kaninchen mit Stressanzeichen trotz Gelassenheit.", "Ruhige Umgebung, feste Routinen."]),
        BFRemedy(name: "Aspen", icon: "🍃",
                 tagline: "Unbestimmte Ängste",
                 summary: "Hilft bei diffuser Grundangst ohne klaren Auslöser.",
                 keywords: ["angst","unruhe","diffus"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Bei plötzlichem Aufschrecken, Rückzug."]),
        BFRemedy(name: "Beech", icon: "🌳",
                 tagline: "Intoleranz, Gereiztheit",
                 summary: "Für Reizbarkeit gegenüber Artgenossen/Menschen.",
                 keywords: ["intoleranz","gereizt"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Bei Rangstreit: Neutralraum/Trennung beachten."]),
        BFRemedy(name: "Centaury", icon: "🌸",
                 tagline: "Zu gefällig",
                 summary: "Für Tiere, die sich zu sehr unterordnen.",
                 keywords: ["unterordnung","passiv"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Schüchterne Kaninchen in neuen Gruppen unterstützen."]),
        BFRemedy(name: "Cerato", icon: "💠",
                 tagline: "Unsicherheit/Orientierung an anderen",
                 summary: "Stärkt eigene Entscheidung/Sicherheit.",
                 keywords: ["unsicherheit","orientierung"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Blicksuche nach Partnertier/Mensch nimmt ab."]),
        BFRemedy(name: "Cherry Plum", icon: "🍒",
                 tagline: "Impulskontrollverlust",
                 summary: "Für Momente, in denen Kontrolle entgleitet.",
                 keywords: ["kontrollverlust","übersprung"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Bei Panik-Sprints Rückzugszonen sichern."]),
        BFRemedy(name: "Chestnut Bud", icon: "🌰",
                 tagline: "Lernblockaden",
                 summary: "Fördert Lernen aus Erfahrungen.",
                 keywords: ["lernen","wiederholung"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Training in Mikro-Schritten: ruhig, kurz, häufig."]),
        BFRemedy(name: "Chicory", icon: "🪻",
                 tagline: "Anspruchsvoll, klammernd",
                 summary: "Für Besitzdenken, übermäßige Zuwendungssuche.",
                 keywords: ["klammern","besitz"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Rituale mit klaren Pausen, Ressourcenmanagement."]),
        BFRemedy(name: "Clematis", icon: "✨",
                 tagline: "Träumerisch, unpräsent",
                 summary: "Mehr Präsenz/Interesse am Hier-und-Jetzt.",
                 keywords: ["träumen","abwesenheit"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Umgebung anreichern (Tunnel, Ebenen, Spiel)."]),
        BFRemedy(name: "Crab Apple", icon: "🍎",
                 tagline: "Reinigung, Ekel",
                 summary: "Unterstützt bei Reinlichkeitsstress.",
                 keywords: ["reinigen","hygiene"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Bei Fellpflege-Zwang Ursachen tierärztlich klären."]),
        BFRemedy(name: "Elm", icon: "🌲",
                 tagline: "Überforderung",
                 summary: "Für sonst stabile Tiere, die vorübergehend überwältigt sind.",
                 keywords: ["überforderung","last"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Bei Umzug/Neugruppierung langsam gewöhnen."]),
        BFRemedy(name: "Gentian", icon: "🪷",
                 tagline: "Entmutigung nach Rückschritt",
                 summary: "Stärkt Zuversicht nach Plateaus.",
                 keywords: ["rückschritt","zweifel"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Feine Reize nach Krankheit erneut dosieren."]),
        BFRemedy(name: "Gorse", icon: "🌼",
                 tagline: "Resignation",
                 summary: "Für Tiere, die „aufgegeben“ wirken.",
                 keywords: ["hoffnungslos","resignation"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Motivation über Lieblingsheu/Partnerkontakt."]),
        BFRemedy(name: "Heather", icon: "🌺",
                 tagline: "Aufmerksamkeitssuche",
                 summary: "Hilft, unabhängiger zu werden.",
                 keywords: ["aufmerksamkeit","klammern"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Ruhige Nähe ohne Dauerfokus."]),
        BFRemedy(name: "Holly", icon: "🍃",
                 tagline: "Eifersucht, Missgunst",
                 summary: "Fördert soziale Wärme/Toleranz.",
                 keywords: ["eifersucht","sozial"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Getrennte Futterzonen bei Neid."]),
        BFRemedy(name: "Honeysuckle", icon: "🌸",
                 tagline: "Vergangenheit/Heimweh",
                 summary: "Erleichtert Ankommen im Jetzt.",
                 keywords: ["vergangenheit","heimweh"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Gewohnte Gerüche/Heu mitnehmen."]),
        BFRemedy(name: "Hornbeam", icon: "🌾",
                 tagline: "Anlaufschwierigkeiten",
                 summary: "Aktiviert sanft bei Startproblemen.",
                 keywords: ["träge","start"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Mini-Aktivierungsreize: frisches Grün, Parcours."]),
        BFRemedy(name: "Impatiens", icon: "💨",
                 tagline: "Ungeduld, Hektik",
                 summary: "Tempo runter, Reize entschleunigen.",
                 keywords: ["ungeduld","hektik"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Trainingsschritte verlangsamen, Warte-Rituale."]),
        BFRemedy(name: "Larch", icon: "🌲",
                 tagline: "Selbstvertrauen",
                 summary: "Stärkt Zutrauen in die eigene Fähigkeit.",
                 keywords: ["mut","selbstvertrauen"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Neue Elemente in Mikro-Schritten."]),
        BFRemedy(name: "Mimulus", icon: "🎯",
                 tagline: "Konkrete Ängste",
                 summary: "Bei identifizierbaren Auslösern (z. B. Staubsauger).",
                 keywords: ["angst","konkret"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Gegenkonditionierung: kleine Reize + Belohnung."]),
        BFRemedy(name: "Mustard", icon: "☁️",
                 tagline: "Plötzliche Schwermut",
                 summary: "Für „Wolkentage“ ohne Anlass.",
                 keywords: ["schwermut","stimmung"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Tageslicht, Bewegung, sanfte Ansprache."]),
        BFRemedy(name: "Oak", icon: "🌳",
                 tagline: "Überkämpfen",
                 summary: "Für Tiere, die trotz Erschöpfung „durchziehen“.",
                 keywords: ["durchhalten","erschöpfung"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Mehr Pausen erzwingen, Entlastung ermöglichen."]),
        BFRemedy(name: "Olive", icon: "🫒",
                 tagline: "Tiefe Erschöpfung",
                 summary: "Regeneration nach Krankheit/Anstrengung.",
                 keywords: ["erschöpfung","regeneration"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Ruhige Zone, nährstoffreiches Frischfutter, Wasser."]),
        BFRemedy(name: "Pine", icon: "🌲",
                 tagline: "Schuld/Selbstvorwurf",
                 summary: "Löst übertriebene Selbstvorwürfe.",
                 keywords: ["schuld","vorwurf"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Keine Strafen; ruhige Zusprache."]),
        BFRemedy(name: "Red Chestnut", icon: "❤️",
                 tagline: "Sorge um andere",
                 summary: "Bei übermäßiger Fürsorge/Angst um Partner.",
                 keywords: ["sorge","abhängigkeit"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Kurzzeit-Trenntraining mit Sichtkontakt."]),
        BFRemedy(name: "Rock Rose", icon: "🪨",
                 tagline: "Panik/Schock",
                 summary: "Akut bei Panikreaktionen.",
                 keywords: ["panik","schock"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Umgebung sichern, Licht dämpfen, leise Stimme."]),
        BFRemedy(name: "Rock Water", icon: "💧",
                 tagline: "Strenge gegen sich selbst",
                 summary: "Hilft bei rigiden Routinen.",
                 keywords: ["rigid","routine"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Kleine Routine-Variationen einführen."]),
        BFRemedy(name: "Scleranthus", icon: "⚖️",
                 tagline: "Schwanken/Unentschiedenheit",
                 summary: "Stärkt Balance/Entscheidungsfähigkeit.",
                 keywords: ["schwanken","balance"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Konstante Signale, klare Handgriffe."]),
        BFRemedy(name: "Star of Bethlehem", icon: "⭐️",
                 tagline: "Schock/Trauma verarbeiten",
                 summary: "Unterstützt nach belastenden Erlebnissen.",
                 keywords: ["trauma","schock"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Sichere Höhle, Ruhe, sanfter Kontakt."]),
        BFRemedy(name: "Sweet Chestnut", icon: "🌰",
                 tagline: "Tiefste Not",
                 summary: "Für sehr belastete Tiere in Grenzlagen.",
                 keywords: ["ausweglos","tiefe not"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Tierarzt checken; Stressreize stark reduzieren."]),
        BFRemedy(name: "Vervain", icon: "🌟",
                 tagline: "Über-Eifer",
                 summary: "Hilft, Überspannung zu lösen.",
                 keywords: ["eifer","überspannt"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Ruhige Beschäftigung, kurze Einheiten."]),
        BFRemedy(name: "Vine", icon: "🍇",
                 tagline: "Dominanz/Härte",
                 summary: "Für harte, überdominante Tiere.",
                 keywords: ["dominanz","kontrolle"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Klare, faire Regeln; Ressourcen managen."]),
        BFRemedy(name: "Walnut", icon: "🛡️",
                 tagline: "Übergänge/Schutz",
                 summary: "Schützt in Phasen des Wechsels.",
                 keywords: ["wechsel","schutz"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Bei Umzug/Partnertierwechsel langsam annähern."]),
        BFRemedy(name: "Water Violet", icon: "🪷",
                 tagline: "Distanziert/eigen",
                 summary: "Fördert verbindliche Nähe ohne Übergriff.",
                 keywords: ["distanziert","eigen"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Kontakt auf Augenhöhe, nicht bedrängen."]),
        BFRemedy(name: "White Chestnut", icon: "💭",
                 tagline: "Gedankenkreisen",
                 summary: "Beruhigt bei innerer Unruhe.",
                 keywords: ["kreisen","unruhe"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Reizarme Ruhezone, Kaubeschäftigung (Heu)."]),
        BFRemedy(name: "Wild Oat", icon: "🌾",
                 tagline: "Richtungs-Suche",
                 summary: "Hilft, Fokus zu finden.",
                 keywords: ["fokus","sinnsuche"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Kleine Ziele/Parcours; Erfolgserlebnisse."]),
        BFRemedy(name: "Wild Rose", icon: "🌹",
                 tagline: "Apathie/Hingegeben",
                 summary: "Hebt Grundantrieb & Interesse.",
                 keywords: ["apathie","interesse"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Milde Aktivierung, Lieblingsfutter, Partnerkontakt."]),
        BFRemedy(name: "Willow", icon: "🥀",
                 tagline: "Groll/Verbitterung",
                 summary: "Löst Ressentiments; macht versöhnlicher.",
                 keywords: ["groll","verbitterung"],
                 forRabbits: true, forDogs: true, forCats: true,
                 hints: ["Konfliktarme Umgebung, klare Routinen."])
    ]
}

#Preview { NavigationStack { BachFlowersView() } }

