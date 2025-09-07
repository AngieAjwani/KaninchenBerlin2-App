import SwiftUI

struct BerlinVetsView: View {
    var body: some View {
        NavigationStack {
            List {
                // BERLIN – Ausgewählte Tierärzte/Kliniken
                Section("Berlin – Kaninchen & Kleinsäuger (Auswahl)") {
                    Link("Valera – Medizinisches Kleintierzentrum (Berlin-Zehlendorf)",
                         destination: URL(string: "https://www.valeraklinikberlin.com/")!)
                    Link("Tierarztpraxis Sörensen (Lichterfelde) – Heimtiere & Zahns­sprechstunde",
                         destination: URL(string: "https://www.tierarztpraxis-soerensen.de/leistungen/heimtiere/")!)
                    Link("Tierzahnarzt Uwe Kubelka – Zahnerkrankungen bei Kaninchen",
                         destination: URL(string: "https://www.vetdent.berlin/")!)
                    Link("Tierklinik Berlin-Marzahn – 24h Klinik",
                         destination: URL(string: "https://www.tierklinik-in-berlin.de/")!)
                    Link("Tierärztekammer Berlin – Notdienst-Übersicht",
                         destination: URL(string: "https://tieraerztekammer-berlin.de/notdienst/")!)
                }

                // UMLAND – Spezialisierte Praxis
                Section("Umland / Spezialisierte Heimtierpraxis") {
                    Link("Praxis für kleine Heimtiere – Dr. A. Ewringmann (Teltow)",
                         destination: URL(string: "https://www.heimtierpraxis-berlin.de/")!)
                }

                // INFOS – Übersichten/Listen
                Section("Infos & Übersichten") {
                    Link("Kaninchenwiese – Tierarztlisten & Zahnärzte (Deutschlandweit)",
                         destination: URL(string: "https://kaninchenwiese.de/gesundheit/allgemeines/kaninchentierarzt/")!)
                    Link("Kaninchenwiese – Zahnärzte (Spezialliste)",
                         destination: URL(string: "https://kaninchenwiese.de/gesundheit/zaehne/tieraerzte/")!)
                }

                // EIGENE VORBEREITUNG – Formular
                Section("Eigene Vorbereitung") {
                    NavigationLink("Tierarzt-Fragebogen") {
                        VetFormView()
                    }
                }
            }
            .navigationTitle("Tierärzte")
        }
    }
}

#Preview {
    BerlinVetsView()
}

