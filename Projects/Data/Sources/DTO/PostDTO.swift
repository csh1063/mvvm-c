//
//  Post.swift
//  rxmvvm
//
//  Created by sanghyeon on 11/6/25.
//

import Foundation

struct PostDTO: Decodable {
    let idx: Int
    let author: AuthorDTO
    let medias: [String]?
    let created: String
    let publicType: String
    let contents: String
    let likeCount: Int
    let isLike: Bool
    let likeName: String?
    let commentCount: Int
}

struct PostResponse: Decodable {
    let list: [PostDTO]
    let hasNext: Bool
}

struct AuthorDTO: Decodable {
    let idx: Int
    let name: String
    let profile: ImageDTO
    let experts: [AuthorExpertDTO]?
}

struct AuthorExpertDTO: Decodable {
    let idx: Int
    let logo: ImageDTO
    let officeName: String
}
