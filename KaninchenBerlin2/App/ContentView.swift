import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            // 1) HOME
            NavigationStack {
                HomeView()
                    .navigationTitle("Home")
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem { Label("Home", systemImage: "house.fill") }

            // 2) HALTUNG
            NavigationStack {
                RabbitHousingView()
                    .navigationTitle("Haltung")
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem { Label("Haltung", systemImage: "house.lodge.fill") }

            // 3) ERNÄHRUNG
            NavigationStack {
                NutritionView()
                    .navigationTitle("Ernährung")
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem { Label("Ernährung", systemImage: "leaf.fill") }

            // 4) GESUNDHEIT
            NavigationStack {
                HealthView()
                    .navigationTitle("Gesundheit")
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem { Label("Gesundheit", systemImage: "cross.case.fill") }

            // 5) TIERÄRZTE (Berlin)
            NavigationStack {
                BerlinVetsView()
                    .navigationTitle("Tierärzte")
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem { Label("Tierärzte", systemImage: "stethoscope") }

            // 6) RASSEN
            NavigationStack {
                BreedsView()
                    .navigationTitle("Rassen")
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem { Label("Rassen", systemImage: "pawprint.fill") }

            // 7) PFLEGE (CARE)
            NavigationStack {
                CareSourcesView()   // <- dein Care-Screen
                    .navigationTitle("Pflege")
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem { Label("Pflege", systemImage: "hands.sparkles") }

            // 8) FRAGEBOGEN
            NavigationStack {
                QuestionaryView()
                    .navigationTitle("Fragebogen")
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem { Label("Fragebogen", systemImage: "questionmark.circle.fill") }

            // 9) MEINE KANINCHEN
            NavigationStack {
                MyRabbitsView()
                    .navigationTitle("Meine Kaninchen")
                    .navigationBarTitleDisplayMode(.inline)
            }
            .tabItem { Label("Meine Kaninchen", systemImage: "hare.fill") }
        }
    }
}

