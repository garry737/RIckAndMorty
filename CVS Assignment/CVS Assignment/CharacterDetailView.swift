//
//  CharacterDetailView.swift
//  CVS Assignment
//
//  Created by Garry Fanata on 1/20/26.
//

import SwiftUI

struct CharacterDetailView: View {

    let characterInfo: CharacterInfo

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                CharacterImageView(imageURL: characterInfo.image)
                Text("Status: \(characterInfo.status)")
                Text("Species: \(characterInfo.species)")
                if !characterInfo.type.isEmpty {
                    Text("type: \(characterInfo.type)")
                }
                Text("origin: \(characterInfo.origin.name)")
                Text("created: \(characterInfo.created.formattedDate)")
                
            }
            .padding()
        }
        .navigationTitle(characterInfo.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct CharacterImageView: View {
    let imageURL: String
    
    var body: some View {
       AsyncImage(url: URL(string: imageURL)) { phase in
           switch phase {
           case .success(let image):
               image
                   .resizable()
                   .scaledToFit()
           default:
               EmptyView()
           }
       }
   }
}

public extension String {
    var formattedDate: String {
        let isoFormatter = ISO8601DateFormatter()
        isoFormatter.formatOptions = [.withInternetDateTime, .withFractionalSeconds]

        guard let date = isoFormatter.date(from: self) else {
            return ""
        }

        let displayFormatter = DateFormatter()
        displayFormatter.dateStyle = .medium
        displayFormatter.timeStyle = .none

        return displayFormatter.string(from: date)
    }
}
