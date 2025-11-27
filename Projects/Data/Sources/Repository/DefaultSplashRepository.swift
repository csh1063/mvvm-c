//
//  DefaultSplashRepository.swift
//  Data
//
//  Created by sanghyeon on 11/19/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Domain

public final class DefaultSplashRepository: SplashRepository {
    private let service: SplashService
    
    public init(service: SplashService) {
        self.service = service
    }
    
    public func initSplash() async throws -> String {
        try await service.initSplash().imageUrl
    }
    
    public func authCheck() async throws -> Bool {
        print("DefaultSplashRepository authCheck")
        return try await service.authCheck().isAuthed
    }
}
