//
//  SearchViewModel.swift
//  CVS Assignment
//
//  Created by Garry Fanata on 1/20/26.
//


import SwiftUI

@MainActor
class SearchViewModel: ObservableObject {
    @Published var searchText: String = ""
    @Published var characters: [CharacterInfo] = []
    @Published var isLoading = false

    private var searchTask: Task<Void, Never>?

    func onSearchTextChange(_ text: String) {
        searchTask?.cancel()

        searchTask = Task {
            guard !Task.isCancelled else { return }
            guard !text.isEmpty else {
                characters = []
                return
            }
            isLoading = true
            do {
                characters = try await RemoteAPIService.shared.fetchData(name: searchText).results
            } catch {
                characters = []
            }
            isLoading = false
        }
    }
}
