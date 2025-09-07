// Features/Care/CareSourcesView.swift
import SwiftUI

struct CareSourcesView: View {
    var body: some View {
        ZStack {
            // gleicher Stil wie die anderen Screens
            LinearGradient(
                colors: [Color.green.opacity(0.18), Color.blue.opacity(0.16)],
                startPoint: .top, endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 16) {
                    // Titel
                    VStack(spacing: 6) {
                        Text("Pflege / Care")
                            .font(.system(.title2, design: .rounded).weight(.semibold))
                            .multilineTextAlignment(.center)
                            .padding(.top, 8)
                        Text("Grundpflege, Quellen & Checklisten (kommt schrittweise).")
                            .font(.system(.subheadline, design: .rounded))
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }

                    // Beispiel-Quellen
                    VStack(alignment: .leading, spacing: 10) {
                        HStack { Image(systemName: "link")
                            Link("Kaninchenwiese – Pflege",
                                 destination: URL(string: "https://kaninchenwiese.de/pflege/")!)
                        }
                        HStack { Image(systemName: "link")
                            Link("Deutscher Tierschutzbund – Zwergkaninchen (PDF)",
                                 destination: URL(string: "https://www.tierschutzbund.de/fileadmin/Seiten/tierschutzbund.de/Downloads/Broschueren/Broschuere_Die_Haltung_von_Zwergkaninchen.pdf")!)
                        }
                        HStack { Image(systemName: "link")
                            Link("Tierärztliche Vereinigung für Tierschutz (TVT)",
                                 destination: URL(string: "https://www.tierschutz-tvt.de/alle-merkblaetter-und-stellungnahmen/")!)
                        }
                    }
                    .font(.system(.subheadline, design: .rounded))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal)
                }
                .padding(.bottom, 24)
            }
        }
        .navigationTitle("Pflege")
        .navigationBarTitleDisplayMode(.inline)
    }
}

