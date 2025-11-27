//
//  SplashDTO.swift
//  rxmvvm
//
//  Created by sanghyeon on 11/9/25.
//

import Foundation

struct SplashResponse: Decodable {
    let imageUrl: String
}

struct AuthCheckResponse: Decodable {
    let isAuthed: Bool
}
