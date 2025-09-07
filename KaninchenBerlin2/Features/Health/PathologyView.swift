// Features/Health/PathologyView.swift
import SwiftUI

struct PathologyView: View {
    var body: some View {
        ZStack {
            // Hintergrund wie die anderen Screens
            LinearGradient(
                colors: [Color.green.opacity(0.18), Color.blue.opacity(0.16)],
                startPoint: .top, endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView {
                LazyVStack(spacing: 18) {

                    // Titelblock
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Pathologie bei Kaninchen")
                            .font(.system(.largeTitle, design: .rounded).weight(.bold))
                        Text("Kurzüberblick zu häufigen Erkrankungen – zur Orientierung im Alltag. Diese Hinweise ersetzen keine tierärztliche Behandlung.")
                            .font(.system(.footnote, design: .rounded))
                            .foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)

                    // Key Facts
                    PathoInfoCard {
                        PathoBullet("Kaninchen zeigen Krankheiten oft spät – beobachte Fresslust, Kot, Aktivität, Körperhaltung.")
                        PathoBullet("Bei Futterverweigerung, Aufgasung, Schiefkopf, Atemnot: **sofort Tierarzt/Notdienst**.")
                        PathoBullet("Gutes Heu ad libitum, viel Frischfutter & Platz beugen vielen Problemen vor.")
                    }

                    // ── Erkrankungen ──────────────────────────────────────────────

                    PathoCard(title: "🦠 Myxomatose") {
                        PathoBullet("Hoch ansteckendes Myxoma-Virus; Übertragung u. a. durch stechende Insekten.")
                        PathoBullet("Schwellungen (Lider/Genitalien), Fieber, Apathie – **Notfall**.")
                        PathoBullet("Vorbeugung: **Impfung**, Insektenschutz, Quarantäne bei Neuzugängen.")
                        PathoLinks {
                            PathoLinkRow("Impfungen – Überblick (Kaninchenwiese)", "https://www.kaninchenwiese.de/gesundheit/impfungen/")
                            PathoLinkRow("Deutscher Tierschutzbund – Kaninchen", "https://www.tierschutzbund.de/tiere/heimtiere/kaninchen/")
                        }
                    }

                    PathoCard(title: "🧬 RHD / RHD2 (Rabbit Hemorrhagic Disease)") {
                        PathoBullet("Caliciviren, oft **perakuter Verlauf** mit hoher Mortalität.")
                        PathoBullet("Apathie, Futterstopp, Fieber, blutiger Nasenausfluss – **sofort Tierarzt**.")
                        PathoBullet("Vorbeugung: **jährliche Impfung** (Schema in der Praxis abstimmen).")
                        PathoLinks {
                            PathoLinkRow("RHD/RHD2 – Info", "https://www.kaninchenwiese.de/gesundheit/impfungen/rhd/")
                        }
                    }

                    PathoCard(title: "😮‍💨 Pasteurellose (Kaninchen-Schnupfen)") {
                        PathoBullet("Bakterielle Atemwegsinfektion; Niesen, Nasen-/Augenausfluss, Atemgeräusche.")
                        PathoBullet("Auslöser reduzieren (Staub, Zugluft, Stress); Umgebung sauber & trocken.")
                        PathoBullet("Diagnostik/Antibiogramm; Therapie konsequent beenden.")
                        PathoLinks {
                            PathoLinkRow("Atemwege – Ratgeber", "https://www.kaninchenwiese.de/gesundheit/atemwege/")
                        }
                    }

                    PathoCard(title: "🧠 E. cuniculi (Enzephalitozoonose)") {
                        PathoBullet("Protozoen; können Nerven, Nieren, Augen betreffen. Schiefkopf/Ataxie möglich.")
                        PathoBullet("Frühtherapie wichtig (z. B. Fenbendazol + Supportiv) – Plan der Praxis befolgen.")
                        PathoBullet("Stressarm, rutschfest, Partnerkontakt sichern.")
                        PathoLinks {
                            PathoLinkRow("EC – Überblick", "https://www.kaninchenwiese.de/gesundheit/neurologisches/enzephalitozoonose-ec/")
                        }
                    }

                    PathoCard(title: "🥴 GI-Stase / Aufgasung") {
                        PathoBullet("Warnzeichen: Futterstopp, kleine/keine Köttel, Schmerzhaltung, Zähneknirschen.")
                        PathoBullet("Akut: **sofort Tierarzt**, warm halten, schonend transportieren; kein Zwangsfüttern bei Ileus-Verdacht.")
                        PathoBullet("Vorbeugung: Heu + Bewegung + langsame Futterwechsel.")
                        PathoLinks {
                            PathoLinkRow("Magen-/Darm-Stillstand – Ratgeber", "https://www.kaninchenwiese.de/gesundheit/verdauung/magen-darm-stillstand/")
                        }
                    }

                    PathoCard(title: "🦷 Zahnprobleme (Spitzen, Fehlstellungen)") {
                        PathoBullet("Futter fällt aus dem Maul, Sabbern, Gewichtsverlust → an Zähne denken.")
                        PathoBullet("Maul-/Röntgenkontrolle, Korrekturen & Ursachenmanagement.")
                        PathoBullet("Raufaserreich (Heu/Äste) & Platz fördern Abrieb und Darmgesundheit.")
                        PathoLinks {
                            PathoLinkRow("Zähne – Überblick", "https://www.kaninchenwiese.de/gesundheit/zaehne/")
                            PathoLinkRow("Äste & Zweige (geeignet)", "https://www.kaninchenwiese.de/ernaehrung/geeignetes/aeste-zweige/")
                        }
                    }

                    PathoCard(title: "🪳 Parasiten (Kokzidien, Milben)") {
                        PathoBullet("Milben: Juckreiz, Schuppen, Haarausfall. Kokzidien: Durchfall/Abmagerung.")
                        PathoBullet("Kot-/Hautuntersuchungen; Umfeld hygienisch; Neuzugänge testen.")
                        PathoLinks {
                            PathoLinkRow("Parasiten – Überblick", "https://www.kaninchenwiese.de/gesundheit/parasiten/")
                        }
                    }

                    Text("Bei Notfallzeichen oder Unsicherheit immer kaninchenerfahrene Praxis kontaktieren.")
                        .font(.system(.footnote, design: .rounded))
                        .foregroundStyle(.secondary)
                        .padding(.horizontal)
                        .padding(.bottom, 8)
                }
                .padding(.top, 10)
                .padding(.bottom, 80) // wichtig: verhindert Überdeckung durch TabBar
            }
            .scrollIndicators(.visible)
        }
        .navigationTitle("Pathologie")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - UI-Bausteine
private struct PathoInfoCard<Content: View>: View {
    @ViewBuilder var content: Content
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 8) {
                Image(systemName: "lightbulb")
                Text("Key Facts")
                    .font(.system(.headline, design: .rounded))
            }
            content
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 18).fill(.ultraThinMaterial))
        .overlay(RoundedRectangle(cornerRadius: 18).stroke(Color.secondary.opacity(0.25), lineWidth: 1))
        .padding(.horizontal)
    }
}

private struct PathoCard<Content: View>: View {
    let title: String
    @ViewBuilder var content: Content
    @State private var open = false
    var body: some View {
        DisclosureGroup(isExpanded: $open) {
            VStack(alignment: .leading, spacing: 8) { content }
                .padding(.top, 8)
        } label: {
            Text(title).font(.system(.headline, design: .rounded))
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(RoundedRectangle(cornerRadius: 18).fill(Color.white.opacity(0.7)))
        .overlay(RoundedRectangle(cornerRadius: 18).stroke(Color.secondary.opacity(0.28), lineWidth: 1))
        .shadow(radius: 1, y: 1)
        .padding(.horizontal)
    }
}

private struct PathoBullet: View {
    let text: String
    init(_ text: String) { self.text = text }
    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Text("•").font(.system(.headline, design: .rounded))
            Text(text).font(.system(.body, design: .rounded))
        }
    }
}

private struct PathoLinks<Content: View>: View {
    @ViewBuilder var content: Content
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Divider().padding(.vertical, 4)
            content
        }
    }
}

private struct PathoLinkRow: View {
    let title: String
    let url: String
    init(_ title: String, _ url: String) { self.title = title; self.url = url }
    var body: some View {
        HStack {
            Image(systemName: "link")
            Link(title, destination: URL(string: url)!)
                .font(.system(.subheadline, design: .rounded))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview { NavigationStack { PathologyView() } }

