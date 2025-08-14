//
//  UserViewModelTests.swift
//  CoverageXTests
//
//  Created by Jeyapalan Bavitharan on 2025-08-14.
//

import XCTest
@testable import CoverageX

final class MockUserService: UserServiceProtocol {
    var mockUsers: [User] = []
    
    func fetchUser() async throws -> [CoverageX.User] {
        return mockUsers
    }
}

final class UserViewModelTests: XCTestCase {

    func testFetchUsers() async {
        let mockUserService = MockUserService()
        mockUserService.mockUsers = [
            User(login: Login(uuid: UUID(uuidString: "907897"), username: "Username 1"), name: Name(title: "Mr", first: "First Name", last: "Last Name"), email: "test1@example.com", phone: "+1234567890", picture: Picture(large: "example.com/image1.jpg", thumbnail: "example.com/thumbnail.jpg"))]
        
        let viewModel = UserViewModel(service: mockUserService)
        await viewModel.fetchUsers()
        
        XCTAssertEqual(viewModel.users.count, 1)
        XCTAssertEqual(viewModel.users.first?.name.first, "First Name")
    }

}
