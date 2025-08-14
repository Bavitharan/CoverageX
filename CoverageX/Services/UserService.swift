//
//  UserService.swift
//  CoverageX
//
//  Created by Jeyapalan Bavitharan on 2025-08-14.
//
import Foundation

protocol UserServiceProtocol {
    func fetchUser() async throws -> [User]
}

final class UserService: UserServiceProtocol {
    func fetchUser() async throws -> [User] {
        guard let url = URL(string: "https://randomuser.me/api/?results=20") else {
            throw URLError(.badURL)
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let httpResponse = response as? HTTPURLResponse, httpResponse.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }
        
//        print(String(data: data, encoding: .utf8) ?? "Invalid JSON")

        let decoded = try JSONDecoder().decode(UserResponse.self, from: data)
        
//        print("Decode \(decoded.results)")

        return decoded.results
    }
}
