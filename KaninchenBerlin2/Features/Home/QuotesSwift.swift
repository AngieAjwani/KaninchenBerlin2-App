
import Foundation

/// Kuratierte Kaninchen-/Hasen-Sprüche, Redewendungen & Impulse.
/// Verständlich formuliert, positiv ausgerichtet. Wechselt täglich.
struct DailyQuotes {

    // MARK: - Kaninchen-Mythen & Kultur
    static let kaninchenKultur: [String] = [
        "Folge dem weißen Kaninchen – dein Weg führt zu dir selbst.",
        "So verrückt wie ein März-Hase – erinnere dich: Anderssein ist auch Stärke.",
        "Im Mond wohnt der Hase – Sinnbild für Ausdauer und leises Arbeiten im Hintergrund.",
        "Der Osterhase bringt Neubeginn – jeder Tag darf ein neuer Anfang sein.",
        "Sag am Monatsanfang: Rabbit, rabbit – ein kleiner Aberglaube für Glück.",
        "Einen Hasen aus dem Hut zaubern – du findest Lösungen, wo andere nichts sehen.",
        "„Down the rabbit hole“ – Tiefer blicken lohnt sich, wenn du Antworten suchst.",
        "Das Jahr des Kaninchens – steht für Frieden, Wachsamkeit und Sanftheit.",
        "Peter Rabbit lehrt Mut – auch kleine Schritte haben Kraft.",
        "Watership Down zeigt: Gemeinschaft macht stark in schweren Zeiten.",
        "Bugs Bunny: Gelassenheit mit Humor öffnet Türen.",
        "Miffy: Schlicht, klar, freundlich – manchmal ist weniger mehr.",
        "Der Hase und der Igel: Hochmut verliert, Beständigkeit gewinnt.",
        "Hasenfuß? Mut wächst, wenn du ihn übst – Schritt für Schritt.",
        "Ein Kaninchen im Mondkuchen – kleine Symbole tragen große Geschichten.",
        "Folge deinem inneren Hasen – Neugier führt zu Selbsterkenntnis."
    ]

    // MARK: - Tägliche Impulse
    static let tagesimpulse: [String] = [
        "Heute ist ein Neubeginn – ein kleiner Sprung genügt.",
        "Neugier öffnet Türen – bleib wach und offen.",
        "Ruhig atmen, achtsam schauen – dann loshoppeln.",
        "Jeden Tag ein kleines Stück weiter – konstant und freundlich.",
        "Gestalte deinen Raum so, dass du dich frei bewegen kannst.",
        "Sanft sein heißt nicht schwach sein – stille Kraft wirkt stärker.",
        "Schaffe Sicherheit – darin wächst Mut.",
        "Balance aus Ruhe und Spiel: beides macht dich lebendig.",
        "Altes darf fallen – Neues wächst nach.",
        "Langsam und stetig führt zum Ziel – nicht die Hast.",
        "Pflege dein Nest – Ordnung bringt Leichtigkeit.",
        "Kleine Rituale haben große Wirkung.",
        "Höre auf leise Signale – sie zeigen dir den Weg.",
        "Teile Wärme – Verbundenheit macht dich stark.",
        "Neugier führt zu Erkenntnis – jeden Tag ein kleines Stück."
    ]

    // MARK: - Auswahl-Logik
    private static func indexForToday(modulo count: Int, date: Date = Date()) -> Int {
        guard count > 0 else { return 0 }
        let cal = Calendar(identifier: .gregorian)
        let day = cal.ordinality(of: .day, in: .year, for: date) ?? 1
        return (day - 1) % count
    }

    static func todaysMyth(date: Date = Date()) -> String {
        let i = indexForToday(modulo: kaninchenKultur.count, date: date)
        return kaninchenKultur[i]
    }

    static func todaysImpulse(date: Date = Date()) -> String {
        let i = indexForToday(modulo: tagesimpulse.count, date: date)
        return tagesimpulse[i]
    }
}
