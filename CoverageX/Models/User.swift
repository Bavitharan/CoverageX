//
//  User.swift
//  CoverageX
//
//  Created by Jeyapalan Bavitharan on 2025-08-14.
//

import Foundation

struct UserResponse: Codable {
    let results: [User]
}

struct User: Codable {
    let login: Login
    let name: Name
    let email: String
    let phone: String
    let picture: Picture
}

struct Login: Codable {
    let uuid: UUID?
    let username: String
}

struct Picture: Codable {
    let large: String
    let thumbnail: String
}

struct Name: Codable {
    let title: String
    let first: String
    let last: String
}


