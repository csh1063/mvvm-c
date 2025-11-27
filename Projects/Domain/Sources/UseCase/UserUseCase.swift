//
//  UserUseCase.swift
//  Domain
//
//  Created by sanghyeon on 11/20/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation

public protocol UserUseCase {
    func login(id: String, pw: String) async throws -> User
    func profile() async throws -> User
    func resetSession() async throws
}

public final class DefaultUserUseCase: UserUseCase {
    let repository: UserRepository
    
    public init(repository: UserRepository) {
        self.repository = repository
    }
    
    public func login(id: String, pw: String) async throws -> User {
        try await repository.login(id: id, pw: pw)
    }
    
    public func profile() async throws -> User {
        try await repository.fetchProfile()
    }
    
    public func resetSession() async throws {
        try await repository.resetSession()
    }
}
