//
//  RemoteAPIService.swift
//  CVS Assignment
//
//  Created by Garry Fanata on 1/20/26.
//

import Foundation

class RemoteAPIService {
    static let shared = RemoteAPIService()
    private init() {}

    func fetchData(name: String? = nil) async throws -> RickAndMortyResponse {
        var components = URLComponents()
        components.scheme = APIConstants.scheme.rawValue
        components.host = APIConstants.host.rawValue
        components.path = APIConstants.path.rawValue
        components.queryItems = [URLQueryItem(name: APIConstants.query.rawValue, value: name)]

        guard let url = components.url else {
            throw APIError.invalidURL
        }
        
        let (data, _) = try await URLSession.shared.data(from: url)

        return try JSONDecoder().decode(RickAndMortyResponse.self, from: data)
    }
}

enum APIError: Error {
    case invalidURL
}

enum APIConstants: String {
    case scheme = "https"
    case host = "rickandmortyapi.com"
    case path = "/api/character"
    case query = "name"
}
