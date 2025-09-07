import SwiftUI

struct MyRabbitsView: View {
    var body: some View {
        NavigationView {
            List {
                Section(header: Text("Meine Kaninchen").font(.headline)) {
                    // Öffnet die Tierübersicht
                    NavigationLink(destination: MyRabbitsView()) {
                        Label("🐇 Tierübersicht", systemImage: "hare")
                    }
                }
                Section(header: Text("Gesundheit & Dokumente").font(.headline)) {
                    NavigationLink(destination: Text("Impfausweis – folgt")) {
                        Label("💉 Impfausweis", systemImage: "syringe")
                    }
                    NavigationLink(destination: Text("Notizen – folgt")) {
                        Label("📝 Notizen", systemImage: "note.text")
                    }
                    NavigationLink(destination: Text("Fragebogen – folgt")) {
                        Label("📋 Fragebogen", systemImage: "list.bullet.rectangle")
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("MyRabbits")
        }
    }
}

#Preview { MyRabbitsView() }

