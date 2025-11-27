//
//  TokenRepository.swift
//  Data
//
//  Created by sanghyeon on 11/20/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation

public protocol TokenRepository {
    func getAccessToken() -> String?
    func saveAccessToken(_ token: String)
    func saveRefreshToken(_ token: String)
    func resetToken()
}

public final class DefaultTokenRepository: TokenRepository {
    private let keychain = KeychainHelper.shared

    public init() {}
    
    public func getAccessToken() -> String? {
        keychain.read("accessToken")
    }

    public func saveAccessToken(_ token: String) {
        keychain.save(token, key: "accessToken")
    }
    
    public func saveRefreshToken(_ token: String) {
        keychain.save(token, key: "refreshToken")
    }
    
    public func resetToken() {
        keychain.delete("accessToken")
        keychain.delete("refreshToken")
    }
}
