import Foundation
import Alamofire
import Combine

class UserViewModel: ObservableObject {
    @Published var users: [User] = []
    @Published var errorMessage: String? = nil
    @Published var isLoading: Bool = false
    
    func fetchUsers() {
        self.isLoading = true
        self.errorMessage = nil
        AF.request("https://fakestoreapi.com/users")
            .validate()
            .responseDecodable(of: [User].self) { response in
                self.isLoading = false
                switch response.result {
                case .success(let users):
                    self.users = users
                case .failure(let error):
                    self.errorMessage = "Error fetching users: \(error.localizedDescription)"
                }
            }
    }
}