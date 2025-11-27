//
//  SplashUseCase.swift
//  Domain
//
//  Created by sanghyeon on 11/19/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

public protocol SplashUseCase {
    func initSplash() async throws -> String
    func authCheck() async throws -> Bool
}

public final class DefaultSplashUseCase: SplashUseCase {
    private let repository: SplashRepository
    
    public init(repository: SplashRepository) {
        self.repository = repository
    }
    
    public func initSplash() async throws -> String {
        try await repository.initSplash()
    }
    
    public func authCheck() async throws -> Bool {
        print("DefaultSplashUseCase authCheck")
        return try await repository.authCheck()
    }
}
