import Foundation

struct Country: Codable {
    let name: CountryName
    let capital: [String]?
    let population: Int
    let region: String
    let flags: CountryFlags
    let cca2: String
    let currencies: [String: Currency]?
    let languages: [String: String]?

    var displayCapital: String {
        capital?.first ?? "No capital information"
    }
}

struct CountryName: Codable {
    let common: String
    let official: String
}

struct CountryFlags: Codable {
    let png: String
    let alt: String?
}

struct Currency: Codable {
    let name: String
    let symbol: String?
}
