import Foundation
import Alamofire
import Combine

class UserViewModel: ObservableObject {
    @Published var users: [User] = []
    
    func fetchUsers() {
        AF.request("https://fakestoreapi.com/users")
            .validate()
            .responseDecodable(of: [User].self) { response in
                switch response.result {
                case .success(let users):
                    self.users = users
                case .failure(let error):
                    print("Error fetching users: \(error.localizedDescription)")
                }
            }
    }
}