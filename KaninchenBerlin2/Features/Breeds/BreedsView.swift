//
//  BreedsView 2.swift
//  KaninchenBerlin2
//
//  Created by Angie Ajwani on 07.09.25.
//


import SwiftUI

struct BreedsView: View {
    @State private var query = ""

    // Hinweis:
    // - Primär verwenden wir Wikimedia Commons (mehrsprachig; de/intl).
    // - Bild-URLs nutzen "Special:FilePath" für die direkte Auslieferung.
    // - Zusätzlich fallbacken wir mit Unsplash/Pexels (lizenzfrei), falls Commons-Bilder mal nicht laden.
    // - Jede Rasse hat 1–2 Bilder + Credits (Attribution/Quelle).

    private let breeds: [Breed] = [

        // 1) Zwergkaninchen / Netherland Dwarf
        Breed(
            name: "Zwergkaninchen (Netherland Dwarf)",
            character: "Sehr klein & wachsam; neugierig, teils scheu. Regelmäßige Zahnkontrollen wichtig.",
            sources: [
                ImageSource(
                    url: "https://commons.wikimedia.org/wiki/Special:FilePath/Netherlands%20dwarf%20rabbit.jpg",
                    credit: "Wikimedia Commons – Netherlands dwarf rabbit (CC BY-SA) · de/intl"
                ),
                ImageSource(
                    url: "https://images.unsplash.com/photo-1546527868-ccb7ee7dfa6a",
                    credit: "Unsplash – @hsnbsrn (freie Nutzung)"
                )
            ]),

        // 2) Holland Lop (kleiner Widder)
        Breed(
            name: "Holland Lop (kleiner Widder)",
            character: "Ruhig, freundlich; Hängeohren regelmäßig kontrollieren (Belüftung/Feuchte).",
            sources: [
                ImageSource(
                    url: "https://commons.wikimedia.org/wiki/Special:FilePath/Holland%20lop%20rabbit.jpg",
                    credit: "Wikimedia Commons – Holland lop rabbit (CC BY-SA)"
                ),
                ImageSource(
                    url: "https://images.unsplash.com/photo-1585518411481-060e9fd2d9f5",
                    credit: "Unsplash – @markulik (freie Nutzung)"
                )
            ]),

        // 3) Riese / Flemish Giant
        Breed(
            name: "Riese (Flemish Giant / Deutscher Riese)",
            character: "Sehr groß & schwer; braucht viel Platz und gelenkschonende, rutschfeste Untergründe.",
            sources: [
                ImageSource(
                    url: "https://commons.wikimedia.org/wiki/Special:FilePath/Female%20Flemish%20giant%20rabbit.jpg",
                    credit: "Wikimedia Commons – Female Flemish giant (CC BY-SA)"
                ),
                ImageSource(
                    url: "https://images.pexels.com/photos/4587995/pexels-photo-4587995.jpeg",
                    credit: "Pexels – cottonbro (freie Nutzung)"
                )
            ]),

        // 4) Rex
        Breed(
            name: "Rex",
            character: "Samtig kurzes Fell (Rexfell); meist ruhig/ausgeglichen; wenig Fellpflege nötig.",
            sources: [
                ImageSource(
                    url: "https://commons.wikimedia.org/wiki/Special:FilePath/Rex%20rabbit.jpg",
                    credit: "Wikimedia Commons – Rex rabbit (CC BY-SA)"
                ),
                ImageSource(
                    url: "https://commons.wikimedia.org/wiki/Special:FilePath/Coconut%20the%20rabbit%2001.jpg",
                    credit: "Wikimedia Commons – Coconut the rabbit (CC BY-SA)"
                )
            ]),

        // 5) Mini Rex
        Breed(
            name: "Mini Rex",
            character: "Kleine Rex-Variante; sanft, menschenzugewandt; sehr feines, samtiges Fell.",
            sources: [
                ImageSource(
                    url: "https://commons.wikimedia.org/wiki/Special:FilePath/Mini%20rex%20bunny.jpg",
                    credit: "Wikimedia Commons – Mini rex bunny (CC BY-SA)"
                ),
                ImageSource(
                    url: "https://images.unsplash.com/photo-1560807707-8cc77767d783",
                    credit: "Unsplash – @erikjanleusink (freie Nutzung)"
                )
            ]),

        // 6) Löwenköpfchen / Lionhead
        Breed(
            name: "Löwenköpfchen (Lionhead)",
            character: "Markante Mähne; freundlich, verspielt. Mähnenpflege gegen Verfilzungen beachten.",
            sources: [
                ImageSource(
                    url: "https://commons.wikimedia.org/wiki/Special:FilePath/Lionhead%20rabbit.jpg",
                    credit: "Wikimedia Commons – Lionhead rabbit (GFDL/CC BY-SA)"
                ),
                ImageSource(
                    url: "https://commons.wikimedia.org/wiki/Special:FilePath/Rabbit%20-%20Lionhead%20breed.jpg",
                    credit: "Wikimedia Commons – Lionhead breed (CC BY-SA)"
                )
            ]),

        // 7) English Angora
        Breed(
            name: "English Angora",
            character: "Sehr langes Wollfell → intensiver Pflegebedarf; ruhiges, sanftes Wesen.",
            sources: [
                ImageSource(
                    url: "https://commons.wikimedia.org/wiki/Special:FilePath/EnglishAngoraRabbit.jpg",
                    credit: "Wikimedia Commons – English Angora (GFDL/CC)"
                ),
                ImageSource(
                    url: "https://commons.wikimedia.org/wiki/Special:FilePath/English%20Angora%20female.jpg",
                    credit: "Wikimedia Commons – English Angora female (CC BY-SA)"
                )
            ]),

        // 8) New Zealand
        Breed(
            name: "New Zealand (White/Red)",
            character: "Mittelgroß–groß; robust, freundlich. Viel Bewegung & Beschäftigung einplanen.",
            sources: [
                ImageSource(
                    url: "https://commons.wikimedia.org/wiki/Special:FilePath/NewZealandWhiteRabbit.jpg",
                    credit: "Wikimedia Commons – New Zealand White (CC BY-SA)"
                ),
                ImageSource(
                    url: "https://commons.wikimedia.org/wiki/Special:FilePath/New%20Zealand%20Red.jpg",
                    credit: "Wikimedia Commons – New Zealand Red (CC BY-SA)"
                )
            ]),

        // 9) Holländer / Dutch
        Breed(
            name: "Holländer (Dutch)",
            character: "Typische Scheckzeichnung; lebhaft, menschenbezogen. Beschäftigung wichtig.",
            sources: [
                ImageSource(
                    url: "https://commons.wikimedia.org/wiki/Special:FilePath/Dutch%20rabbit%20%2816430810476%29.jpg",
                    credit: "Wikimedia Commons – Dutch rabbit (CC BY-SA)"
                ),
                ImageSource(
                    url: "https://commons.wikimedia.org/wiki/Special:FilePath/Beautiful%20dutch%20rabbit.jpg",
                    credit: "Wikimedia Commons – Beautiful Dutch rabbit (CC BY-SA)"
                )
            ]),

        // 10) Englische Schecke / English Spot
        Breed(
            name: "Englische Schecke (English Spot)",
            character: "Lauffreudig, neugierig; typische Punkte & Rückenlinie.",
            sources: [
                ImageSource(
                    url: "https://commons.wikimedia.org/wiki/Special:FilePath/English%20Spot%20Black.JPG",
                    credit: "Wikimedia Commons – English Spot Black (CC BY-SA)"
                ),
                ImageSource(
                    url: "https://commons.wikimedia.org/wiki/Special:FilePath/English%20Spot%20kits%20with%20mom.jpg",
                    credit: "Wikimedia Commons – English Spot kits (CC BY-SA)"
                )
            ])
    ]

    private var filtered: [Breed] {
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard q.isEmpty == false else { return breeds }
        return breeds.filter {
            $0.name.localizedCaseInsensitiveContains(q) || $0.character.localizedCaseInsensitiveContains(q)
        }
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {

                Text("Kaninchenrassen")
                    .font(.largeTitle).fontWeight(.bold)
                    .fontDesign(.rounded)
                    .padding(.top, 6)

                Text("Auswahl wichtiger Rassen mit Kurzbeschreibung und frei nutzbaren Bildern (Commons + Fallback).")
                    .font(.footnote)
                    .fontDesign(.rounded)
                    .foregroundStyle(.secondary)

                TextField("Suchen (z. B. Rex, Widder, Zwerg …)", text: $query)
                    .textFieldStyle(.roundedBorder)
                    .fontDesign(.rounded)

                LazyVStack(spacing: 14) {
                    ForEach(filtered) { b in
                        BreedCard(breed: b)
                    }
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 24)
        }
        .navigationTitle("Rassen")
    }
}

// MARK: - UI-Bausteine

private struct BreedCard: View {
    let breed: Breed
    @State private var showCredits = false

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {

            // Galerie (1–2 Fotos) mit Seiten-Indikator
            if breed.sources.isEmpty == false {
                TabView {
                    ForEach(breed.sources, id: \.url) { src in
                        AsyncImage(url: URL(string: src.url)) { phase in
                            switch phase {
                            case .empty:
                                ZStack {
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color(.tertiarySystemBackground))
                                    ProgressView()
                                }.frame(height: 190)

                            case .success(let img):
                                img.resizable()
                                    .scaledToFill()
                                    .frame(height: 190)
                                    .clipShape(RoundedRectangle(cornerRadius: 16))

                            case .failure:
                                ZStack {
                                    RoundedRectangle(cornerRadius: 16)
                                        .fill(Color(.tertiarySystemBackground))
                                    VStack(spacing: 6) {
                                        Image(systemName: "photo")
                                        Text("Bild konnte nicht geladen werden")
                                            .font(.footnote)
                                            .foregroundStyle(.secondary)
                                    }
                                }
                                .frame(height: 190)

                            @unknown default:
                                EmptyView().frame(height: 190)
                            }
                        }
                    }
                }
                .frame(height: 190)
                .tabViewStyle(.page(indexDisplayMode: .automatic))
                .clipShape(RoundedRectangle(cornerRadius: 16))
            }

            // Beschreibung + Attribution
            VStack(alignment: .leading, spacing: 6) {
                Text(breed.name)
                    .font(.headline)
                    .fontDesign(.rounded)

                Text(breed.character)
                    .font(.body)
                    .fontDesign(.rounded)
                    .fixedSize(horizontal: false, vertical: true)

                Button {
                    showCredits.toggle()
                } label: {
                    Label("Quellen / Attribution", systemImage: "info.circle")
                }
                .buttonStyle(.borderless)
                .font(.footnote)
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
        .alert("Bildquellen", isPresented: $showCredits) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(breed.sources.map { "• \($0.credit)" }.joined(separator: "\n"))
        }
    }
}

// MARK: - Modelle

private struct Breed: Identifiable {
    let id = UUID()
    let name: String
    let character: String
    let sources: [ImageSource]
}

private struct ImageSource: Hashable {
    let url: String
    let credit: String // kurze Attribution (z. B. „Wikimedia Commons – … (CC BY-SA)“ oder „Unsplash – @user“)
}

#Preview {
    NavigationStack { BreedsView() }
}
