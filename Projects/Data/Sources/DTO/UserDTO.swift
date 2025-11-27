//
//  Author.swift
//  rxmvvm
//
//  Created by sanghyeon on 11/6/25.
//

// Author.swift
import Foundation

struct AuthTokenDTO: Decodable {
    let accessToken: String
    let refreshToken: String
}

struct UserDTO: Decodable {
    let idx: Int
    let name: String
    let profile: ImageDTO
    let email: String
    let phone: String
    let experts: [ExpertDTO]?
}

struct ExpertDTO: Decodable {
    let idx: Int
    let job: String
    let position: String
    let officeName: String
    let logo: ImageDTO
}
