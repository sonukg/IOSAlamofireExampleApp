import SwiftUI

struct UserDetailView: View {
    let user: User
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                // Name Section
                Text("Name")
                    .font(.title2)
                    .bold()
                Text("\(user.name.firstname) \(user.name.lastname)")
                    .font(.title3)
                
                // Username Section
                Text("Username")
                    .font(.title2)
                    .bold()
                Text(user.username)
                    .font(.title3)
                
                // Email Section
                Text("Email")
                    .font(.title2)
                    .bold()
                Text(user.email)
                    .font(.title3)
                
                // Address Section
                Text("Address")
                    .font(.title2)
                    .bold()
                Text("\(user.address.street), \(user.address.city)")
                    .font(.title3)
                Text("Zipcode: \(user.address.zipcode)")
                    .font(.title3)
                
                // Geolocation Section
                Text("Geolocation")
                    .font(.title2)
                    .bold()
                Text("Lat: \(user.address.geolocation.lat), Long: \(user.address.geolocation.long)")
                    .font(.title3)
                
                // Phone Section
                Text("Phone")
                    .font(.title2)
                    .bold()
                Text(user.phone)
                    .font(.title3)
            }
            .padding()
        }
        .navigationTitle("User Details")
    }
}