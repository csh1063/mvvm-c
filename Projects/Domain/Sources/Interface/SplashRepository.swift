//
//  SplashRepository.swift
//  Domain
//
//  Created by sanghyeon on 11/19/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation

public protocol SplashRepository {
    func initSplash() async throws -> String
    func authCheck() async throws -> Bool
}
