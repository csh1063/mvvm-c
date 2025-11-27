//
//  NetworkError.swift
//  Domain
//
//  Created by sanghyeon on 11/24/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation

public enum NetworkError: Error {
    case urlError
    case networkFailed(Error)
    case invalidResponse
    case decodingFailed(Error)
}
