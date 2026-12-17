import Foundation

struct Country: Codable {
    let name: String
    let alpha2Code: String
    let capital: String?
    let population: Int
    let region: String
    let flag: String
    let currencies: [Currency]?
    let languages: [Language]?
}

struct Currency: Codable {
    let code: String
    let name: String
    let symbol: String?
}

struct Language: Codable {
    let iso639_1: String?
    let name: String
}
