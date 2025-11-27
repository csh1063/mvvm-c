//
//  SplashService.swift
//  Data
//
//  Created by sanghyeon on 11/18/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import Domain
import Moya

public final class SplashService {
    private let provider: BaseProvider<SplashAPI>
    
    public init(provider: BaseProvider<SplashAPI>) {
        self.provider = provider
    }

    func initSplash() async throws -> SplashResponse {
        try await provider.request(.splashImage)
    }
    
    func authCheck() async throws -> AuthCheckResponse {
        try await provider.request(.authCheck)
    }
}
