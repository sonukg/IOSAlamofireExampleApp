import SwiftUI

struct UserListView: View {
    @StateObject private var viewModel = UserViewModel()
    
    var body: some View {
        NavigationView {
            List(viewModel.users) { user in
                NavigationLink(destination: UserDetailView(user: user)) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("\(user.name.firstname) \(user.name.lastname)")
                            .font(.headline)
                        Text(user.username)
                            .font(.subheadline)
                            .foregroundColor(.gray)
                        Text(user.email)
                            .font(.subheadline)
                            .foregroundColor(.blue)
                    }
                    .padding(.vertical, 8)
                }
            }
            .navigationTitle("Users")
            .onAppear {
                viewModel.fetchUsers()
            }
        }
    }
}