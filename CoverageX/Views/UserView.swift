//
//  UserView.swift
//  CoverageX
//
//  Created by Jeyapalan Bavitharan on 2025-08-14.
//

import SwiftUI

struct UserView: View {
    @State private var viewModel = UserViewModel()
    @State private var searchText = ""
    
    private var filteredUsers: [User] {
        if searchText.isEmpty {
            return viewModel.users
        } else {
            return viewModel.users.filter {
                $0.name.first.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
    
    var body: some View {
        NavigationView {
            List(filteredUsers, id: \.login.uuid) { user in
                NavigationLink(destination: UserDetailView(user: user)) {
                    HStack {
                        AsyncImage(url: URL(string: user.picture.thumbnail)) { image in
                            image.resizable()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 44, height: 44)
                        Text(user.name.first)
                            .font(.title2)
                    }
                }
            }
            .navigationTitle("Users")
            .refreshable {
                await viewModel.fetchUsers()
            }
            .searchable(text: $searchText, prompt:"Search by name")
        }
    }
}

#Preview {
    UserView()
}
