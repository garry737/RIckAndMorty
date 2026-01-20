//
//  SearchView.swift
//  CVS Assignment
//
//  Created by Garry Fanata on 1/20/26.
//

import SwiftUI

struct SearchView: View {
    
    @StateObject private var viewModel = SearchViewModel()
    
    var body: some View {
        NavigationStack {
            List(viewModel.characters) { character in
                NavigationLink(value: character) {
                    Text(character.name)
                }
            }
            .overlay {
                if viewModel.isLoading {
                    ProgressView()
                }
            }
            .searchable(text: $viewModel.searchText, prompt: "Search")
            .onChange(of: viewModel.searchText) { _,  newValue in
                viewModel.onSearchTextChange(newValue)
            }
            .navigationDestination(for: CharacterInfo.self) { character in
                CharacterDetailView(characterInfo: character)
            }
        }
    }
}

