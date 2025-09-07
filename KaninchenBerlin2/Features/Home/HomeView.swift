import SwiftUI

struct HomeView: View {
    var body: some View {
        ZStack {
            // Hintergrund: sanfter Grün→Blau-Verlauf („Wiese“ nach Himmel)
            LinearGradient(
                colors: [Color.green.opacity(0.18), Color.blue.opacity(0.16)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 22) {

                    // Hero-Bild: deine drei Kaninchen
                    Image("homeHeroRabbits") // oder "IMG_4514", je nach Asset-Name
                        .resizable()
                        .scaledToFill()
                        .frame(width: 260, height: 180)
                        .clipped()
                        .cornerRadius(22)
                        .shadow(color: .black.opacity(0.12), radius: 8, x: 0, y: 4)
                        .padding(.top, 8)

                    // Titelbereich – zentriert, runde Systemschrift
                    VStack(spacing: 6) {
                        Text("Kaninchen Berlin Home")
                            .font(.system(.title2, design: .rounded).weight(.semibold))
                            .multilineTextAlignment(.center)
                        Text("Sanfte Impulse & kleine Mythen – täglich neu.")
                            .font(.system(.subheadline, design: .rounded))
                            .foregroundStyle(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }

                    // Karte 1: Tagesimpuls
                    QuoteCard(
                        title: "Tagesimpuls",
                        emoji: "🌱",
                        text: DailyQuotes.todaysImpulse(),
                        accent: .green,
                        centered: true,
                        italic: true
                    )

                    // Karte 2: Kaninchen-Mythos / Kultur
                    QuoteCard(
                        title: "Kaninchen-Mythos",
                        emoji: "🐇",
                        text: DailyQuotes.todaysMyth(),
                        accent: .teal,
                        centered: true
                    )

                    // Kleiner Footer
                    Text("Viel Freude mit deinen Langohren 🥕")
                        .font(.system(.footnote, design: .rounded))
                        .foregroundStyle(.secondary)
                        .padding(.bottom, 32)
                }
                .padding(.top, 10)
            }
        }
        .navigationTitle("Home")
    }
}

// MARK: - Wiederverwendbare, bunte Karte (zentriert, runde Schrift)
private struct QuoteCard: View {
    let title: String
    let emoji: String
    let text: String
    var accent: Color = .green
    var centered: Bool = false
    var italic: Bool = false

    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 8) {
                Text(emoji)
                Text(title)
                    .font(.system(.headline, design: .rounded))
            }
            .frame(maxWidth: .infinity, alignment: centered ? .center : .leading)

            Text(text)
                .font(italic ? .system(.body, design: .rounded).italic()
                             : .system(.body, design: .rounded))
                .multilineTextAlignment(centered ? .center : .leading)
                .frame(maxWidth: .infinity, alignment: centered ? .center : .leading)
        }
        .padding(18)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(accent.opacity(0.12))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .stroke(accent.opacity(0.28), lineWidth: 1)
        )
        .shadow(radius: 1, y: 1)
        .padding(.horizontal)
    }
}

#Preview { NavigationStack { HomeView() } }

