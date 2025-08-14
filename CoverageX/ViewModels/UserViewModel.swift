//
//  UserViewModel.swift
//  CoverageX
//
//  Created by Jeyapalan Bavitharan on 2025-08-14.
//

import Foundation
import Observation

@Observable
class UserViewModel {
    var users: [User] = []
    
    private let service: UserServiceProtocol
    
    init(service: UserServiceProtocol = UserService()) {
        self.service = service
        Task {
            await fetchUsers()
        }
    }
    
    func fetchUsers() async {
        do {
            users = try await service.fetchUser()
//            print(users)
        }catch {
            print("Failed to fetch: \(error)")
        }
    }
}
