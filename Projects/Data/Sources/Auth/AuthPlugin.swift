//
//  AuthPlugin.swift
//  Data
//
//  Created by sanghyeon on 11/20/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import Moya

public final class AuthPlugin: PluginType {
    let tokenRepo: TokenRepository

    public init(tokenRepo: TokenRepository) {
        self.tokenRepo = tokenRepo
    }

    public func prepare(_ request: URLRequest, target: TargetType) -> URLRequest {
        var request = request
        if let target = target as? BaseAPI, target.requiresAuth,
           let token = tokenRepo.getAccessToken() {
            request.addValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }
        return request
    }
}
