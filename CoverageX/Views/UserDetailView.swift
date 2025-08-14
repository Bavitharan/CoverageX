//
//  UserDetailView.swift
//  CoverageX
//
//  Created by Jeyapalan Bavitharan on 2025-08-14.
//

import SwiftUI

struct UserDetailView: View {
    let user: User
    
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text("\(user.name.first) \(user.name.last)")
                .font(.title2)
            Text("Email: \(user.email)")
            Text("Phone number: \(user.phone)")
            AsyncImage(url: URL(string: user.picture.large)) { image in
                image.resizable()
            } placeholder: {
                ProgressView()
            }
            .scaledToFit()

            Spacer()
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

#Preview {
    UserDetailView(user: User(login: Login(uuid: UUID(uuidString: "67887654-3210-1234-5678-90ABCDEF1234"), username: "Username 1"), name: Name(title: "Mr", first: "Meeee", last: "Neee"), email: "hello@gmail.com", phone: "D20 D22-5490", picture: Picture(large: "https://randomuser.me/api/portraits/men/43.jpg", thumbnail: "https://randomuser.me/api/portraits/thumb/men/43.jpg")))
}
