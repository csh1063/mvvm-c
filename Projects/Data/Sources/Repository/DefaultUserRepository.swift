//
//  DefaultUserRepository.swift
//  Data
//
//  Created by sanghyeon on 11/20/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import Domain

public final class DefaultUserRepository: UserRepository {
    private let service: UserService
    private let tokenRepository: TokenRepository
    
    public init(service: UserService, tokenRepository: TokenRepository) {
        self.service = service
        self.tokenRepository = tokenRepository
    }
    
    public func login(id: String, pw: String) async throws -> User {
        let result = try await service.postLogin(id: id, pw: pw)
        
        tokenRepository.saveAccessToken(result.accessToken)
        tokenRepository.saveRefreshToken(result.refreshToken)
//        SessionManager.shared.save(token: result.accessToken, refreshToken: result.refreshToken)
        
        return try await self.fetchProfile()
    }
    
    public func fetchProfile() async throws -> User {
        let result = try await service.getProfile()
        let user = result.toUser()
        SessionManager.shared.set(user: user)
        return user
    }
    
    public func resetSession() async throws -> Void {
        tokenRepository.resetToken()
        SessionManager.shared.clear()
    }
}
