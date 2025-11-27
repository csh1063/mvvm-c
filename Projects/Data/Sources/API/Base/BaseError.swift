//
//  BaseError.swift
//  RecipeManager
//
//  Created by sanghyeon on 9/5/25.
//

import Moya

enum BaseError: Error {
    case networkError(String)
    case decodingError(String)
    case unknown(Error)

    init(from moyaError: MoyaError) {
        switch moyaError {
        case .underlying(let error, _):
            self = .networkError(error.localizedDescription)
        case .objectMapping(_, _):
            self = .decodingError("Decoding error")
        default:
            self = .unknown(moyaError)
        }
    }
}
