//
//  BaseDTO.swift
//  rxmvvm
//
//  Created by sanghyeon on 11/9/25.
//

import Foundation

struct BaseDTO<T: Decodable>: Decodable {
    let result: Bool
    let data: T?
}

struct BaseNil: Decodable {
}

struct ImageDTO: Decodable {
    let idx: Int
    let thumb: String
    let normal: String
    let origin: String
    let width: Int
    let height: Int
}
