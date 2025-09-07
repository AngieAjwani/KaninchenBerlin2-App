// Features/Housing/RabbitHousingView.swift
import SwiftUI

struct RabbitHousingView: View {
    var body: some View {
        ZStack {
            // Hintergrund wie Home/Nutrition
            LinearGradient(
                colors: [Color.green.opacity(0.18), Color.blue.opacity(0.16)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 22) {

                    // Titel
                    VStack(spacing: 6) {
                        Text("Haltung / Gehege")
                            .font(.system(.title2, design: .rounded).weight(.semibold))
                            .multilineTextAlignment(.center)
                        Text("Recht & Praxis: Gehege bauen, sichern, ausstatten")
                            .font(.system(.subheadline, design: .rounded))
                            .foregroundColor(.secondary) // kompatibel
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }
                    .padding(.top, 8)

                    // 1) Rechtlicher Rahmen (DE)
                    RabbitInfoCard(accent: .green) {
                        HStack(spacing: 8) {
                            Text("⚖️")
                            Text("Rechtlicher Rahmen (Deutschland)")
                                .font(.system(.headline, design: .rounded))
                        }
                        VStack(alignment: .leading, spacing: 8) {
                            RabbitBullet("§ 2 Tierschutzgesetz: art- & bedürfnisgerechte Unterbringung; Bewegung darf nicht so eingeschränkt werden, dass Leiden/Schäden entstehen.")
                            RabbitBullet("Für Heimtiere keine feste m²-Zahl im Gesetz; Behörden orientieren sich an tierärztlichen Leitlinien (TVT).")
                            RabbitBullet("Nicht verwechseln: TierSchNutztV regelt Zucht/Mast – nicht Heimtiere im Wohnzimmer.")
                        }
                        .padding(.top, 4)
                        VStack(spacing: 6) {
                            RabbitLinkRow("§ 2 TierSchG (Gesetze-im-Internet)", "https://www.gesetze-im-internet.de/tierschg/__2.html")
                            RabbitLinkRow("WD Bundestag: Vorgaben Haustierhaltung (Übersicht)", "https://www.bundestag.de/resource/blob/928356/WD-5-150-22-pdf.pdf")
                            RabbitLinkRow("TierSchNutztV – Kaninchen (Nutztiere)", "https://www.gesetze-im-internet.de/tierschnutztv/__32.html")
                        }
                    }

                    // 2) Anerkannte Standards (TVT/Verbände)
                    RabbitInfoCard(accent: .teal) {
                        HStack(spacing: 8) {
                            Text("📏")
                            Text("Anerkannte Standards (TVT/Verbände)")
                                .font(.system(.headline, design: .rounded))
                        }
                        VStack(alignment: .leading, spacing: 8) {
                            RabbitBullet("Richtwert: ca. 6 m² Grundfläche für 2 Kaninchen (Dauerhaltung), + ~20 % je weiterem Tier.")
                            RabbitBullet("Paar-/Gruppenhaltung ist Standard; Einzelhaltung vermeiden.")
                            RabbitBullet("Struktur: Ebenen, Verstecke, Buddelmöglichkeiten, Heu ad libitum; tägliche Beschäftigung.")
                        }
                        .padding(.top, 4)
                        VStack(spacing: 6) {
                            RabbitLinkRow("TVT-Merkblatt 157 – Heimtiere: Kaninchen (2019)", "https://www.tierschutz-tvt.de/alle-merkblaetter-und-stellungnahmen/?did=38&download=TVT-MB_157_Heimtiere-Kaninchen_09.2019.pdf&no_cache=1")
                            RabbitLinkRow("TVT-Unterlagen (2024) – Überblick/Flächenbedarf", "https://www.tierschutz-tvt.de/alle-merkblaetter-und-stellungnahmen/?L=0&did=182&download=MB131.05_Kaninchen_April.2024_25.02.pdf&no_cache=1")
                            RabbitLinkRow("Deutscher Tierschutzbund – Broschüre Zwergkaninchen (2024)", "https://www.tierschutzbund.de/fileadmin/Seiten/tierschutzbund.de/Downloads/Broschueren/Broschuere_Die_Haltung_von_Zwergkaninchen.pdf")
                            RabbitLinkRow("Hintergrund Mindestmaße (Erklärung)", "https://kaninchenwiese.de/haltung/hintergruende/mindestmasse-2/")
                        }
                    }

                    // 3) Umgebung, Licht & Sicherheit
                    RabbitInfoCard(accent: .mint) {
                        HStack(spacing: 8) {
                            Text("🌤️")
                            Text("Umgebung, Licht & Sicherheit")
                                .font(.system(.headline, design: .rounded))
                        }
                        VStack(alignment: .leading, spacing: 8) {
                            RabbitBullet("Innenhaltung: Tageslicht-Rhythmus; ggf. UV-B-Versorgung mit Tierärzt:in abstimmen.")
                            RabbitBullet("Außenhaltung: witterungsfester, zugluftfreier Schutzraum; Raubtierschutz rundum (auch oben).")
                            RabbitBullet("Struktur: verschiedene Ebenen, Verstecke, Buddelbereich; rutschfester Boden.")
                        }
                        .padding(.top, 4)
                        VStack(spacing: 6) {
                            RabbitLinkRow("TVT 2024 – Hinweise u. a. zu Licht/Innenhaltung", "https://www.tierschutz-tvt.de/alle-merkblaetter-und-stellungnahmen/?L=0&did=182&download=MB131.05_Kaninchen_April.2024_25.02.pdf&no_cache=1")
                            RabbitLinkRow("Tierschutzbund 2024 – Haltung & Ausstattung", "https://www.tierschutzbund.de/fileadmin/Seiten/tierschutzbund.de/Downloads/Broschueren/Broschuere_Die_Haltung_von_Zwergkaninchen.pdf")
                        }
                    }

                    // 4) Gehege bauen (Anleitungen & Beispiele)
                    RabbitInfoCard(accent: .cyan) {
                        HStack(spacing: 8) {
                            Text("🛠️")
                            Text("Gehege bauen: Anleitungen & Beispiele")
                                .font(.system(.headline, design: .rounded))
                        }
                        VStack(alignment: .leading, spacing: 8) {
                            RabbitBullet("Außen: Bodensicherung gegen Buddeln & Raubtiere; ausbruchs- & einbruchsicher; Abdeckung oben.")
                            RabbitBullet("Innen: große, strukturierte Flächen, rutschfester Boden, Buddelkisten, erhöhte Liegeflächen.")
                            RabbitBullet("Volierendraht ist langlebiger/robuster als dünnes Sechseckgeflecht (Mardersicherheit).")
                        }
                        .padding(.top, 4)
                        VStack(spacing: 6) {
                            RabbitLinkRow("Gartengehege bauen – Bodensicherung/Varianten", "https://kaninchenwiese.de/haltung/aussenhaltung/gartengehege-bauen/")
                            RabbitLinkRow("Mardersicheres Gehege – Drahtwahl & Wartung", "https://kaninchenwiese.de/haltung/aussenhaltung/gartengehege-bauen/mardersicheres-gehege-fuer-kaninchen/")
                            RabbitLinkRow("Gehege-Beispiele (Innen & Außen)", "https://www.kanincheninsel-egelsbach.de/gehegebeispiele/")
                            RabbitLinkRow("DIY Schritt-für-Schritt", "https://www.kaninchen-ratgeber.com/kaninchenstall/kaninchengehege/kaninchengehege-selber-bauen/")
                        }
                    }

                    // 5) Materialien & Bezugsquellen
                    RabbitInfoCard(accent: .orange) {
                        HStack(spacing: 8) {
                            Text("🧱")
                            Text("Materialien & Bezugsquellen")
                                .font(.system(.headline, design: .rounded))
                        }
                        VStack(alignment: .leading, spacing: 8) {
                            RabbitBullet("Volierendraht (ca. 12–19 mm) punktgeschweißt, verzinkt – stabil & mardersicher.")
                            RabbitBullet("Holzrahmen (außen druckimprägniert), Schrauben/Unterlegscheiben, wetterfeste Dachplatten.")
                            RabbitBullet("Bodensicherung: einliegender Draht/Platten oder tief eingegrabener Zaun.")
                        }
                        .padding(.top, 4)
                        VStack(spacing: 6) {
                            RabbitLinkRow("HORNBACH – Hasen-/Volierendraht (Übersicht)", "https://www.hornbach.de/c/garten/gartenzaeune-sichtschutz/metallzaeune/drahtzaeune/hasendraht-volierendraht/S956/")
                            RabbitLinkRow("BAUHAUS – Volierendraht (Auswahl)", "https://www.bauhaus.info/volierendraht/c/10005062")
                            RabbitLinkRow("Gartenzaunshop – Volierendraht (Maschenweiten)", "https://www.gartenzaunshop24.de/volierendraht/")
                        }
                    }

                    // 6) Buddelkiste & Schutzraum
                    RabbitInfoCard(accent: .indigo) {
                        HStack(spacing: 8) {
                            Text("🏠")
                            Text("Buddelkisten & Schutzraum")
                                .font(.system(.headline, design: .rounded))
                        }
                        VStack(alignment: .leading, spacing: 8) {
                            RabbitBullet("Buddelkisten (Sand/Erde) groß genug & rutschsicher; Kanten entschärfen.")
                            RabbitBullet("Schutzraum außen: dauerhaft zugänglich, witterungsfest, genug Platz für Seitenlage & Männchen.")
                        }
                        .padding(.top, 4)
                        VStack(spacing: 6) {
                            RabbitLinkRow("Buddelkisten – Anleitung & Größenideen", "https://kaninchenwiese.de/buddelkisten-fuer-kaninchen/")
                            RabbitLinkRow("Buddelkiste – Hinweise (Ratgeber)", "https://www.kaninchen-ratgeber.com/kaninchenstall/kaninchenstall-einrichtung/buddelkiste-kaninchen/")
                            RabbitLinkRow("Tierwohlvortrag (ZZF 2024)", "https://www.zzf.de/fileadmin/ZZF/Veranstaltungen/Symposium/2024/Downloads/03_Woehr_Kaninchen_Meerschweinchen.pdf")
                        }
                    }

                    // 7) Orientierung CH/AT (ergänzend)
                    RabbitInfoCard(accent: .purple) {
                        HStack(spacing: 8) {
                            Text("🌍")
                            Text("Recht/Orientierung (CH/AT)")
                                .font(.system(.headline, design: .rounded))
                        }
                        VStack(alignment: .leading, spacing: 8) {
                            RabbitBullet("Schweiz: Tierschutzverordnung (TSchV) als Orientierung; kantonale Vorgaben beachten.")
                            RabbitBullet("Österreich: Merkblätter der Tierschutzombudsstelle Wien mit Praxisempfehlungen.")
                        }
                        .padding(.top, 4)
                        VStack(spacing: 6) {
                            RabbitLinkRow("CH: TSchV (Fedlex)", "https://www.fedlex.admin.ch/eli/cc/2008/416/de")
                            RabbitLinkRow("AT: TOW Wien – Merkblatt Kaninchenhaltung (PDF)", "https://www.tieranwalt.at/fxdata/tieranwalt/prod/media/files/2023/TOW-Merkblatt_Kaninchenhaltung.pdf")
                        }
                    }

                    Text("Hinweis: Links als Einstieg – Maße/Technik immer an dein Gelände & deine Tiere anpassen.")
                        .font(.system(.footnote, design: .rounded))
                        .foregroundColor(.secondary)
                        .padding(.bottom, 24)
                }
                .padding(.vertical, 8)
            }
        }
        .navigationTitle("Haltung")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Helper (eindeutige Namen, keine Kollisionen)
private struct RabbitInfoCard<Content: View>: View {
    var accent: Color = .green
    @ViewBuilder var content: Content
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            content
        }
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(accent.opacity(0.12))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .stroke(accent.opacity(0.28), lineWidth: 1)
        )
        .shadow(radius: 1) // kompatibel
        .padding(.horizontal)
    }
}

private struct RabbitBullet: View {
    let text: String
    init(_ text: String) { self.text = text }
    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Text("•")
                .font(.system(.headline, design: .rounded))
            Text(text)
                .font(.system(.body, design: .rounded))
        }
    }
}

private struct RabbitLinkRow: View {
    let title: String
    let urlString: String
    init(_ title: String, _ urlString: String) {
        self.title = title
        self.urlString = urlString
    }
    var body: some View {
        HStack {
            Image(systemName: "link")
            if let url = URL(string: urlString) {
                Link(title, destination: url)
                    .font(.system(.subheadline, design: .rounded))
            } else {
                Text(title)
                    .font(.system(.subheadline, design: .rounded))
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

