import Foundation

// MARK: - User Model
struct User: Codable, Identifiable {
    let id: Int
    let email: String
    let username: String
    let name: Name
    let address: Address
    let phone: String
    
    struct Name: Codable {
        let firstname: String
        let lastname: String
    }
    
    struct Address: Codable {
        let geolocation: Geolocation
        let city: String
        let street: String
        let number: Int
        let zipcode: String
        
        struct Geolocation: Codable {
            let lat: String
            let long: String
        }
    }
}