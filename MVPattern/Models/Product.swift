import Foundation

struct Product: Identifiable, Decodable {
    let id: Int
    let title: String
    let price: Double
}
