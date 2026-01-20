//
//  RickAndMortyResponse.swift
//  CVS Assignment
//
//  Created by Garry Fanata on 1/20/26.
//

struct RickAndMortyResponse: Decodable {
    let info: ResultsInfo
    let results: [CharacterInfo]
}

struct ResultsInfo: Decodable{
    let count: Int
    let pages: Int
    let next: String?
    let prev: String?
}

struct CharacterInfo: Decodable, Identifiable, Hashable {
    let id: Int
    let name: String
    let status: String
    let species: String
    let type: String
    let origin: Origin
    let image: String
    let created: String
    
    struct Origin: Decodable, Hashable {
        let name: String
    }
}


