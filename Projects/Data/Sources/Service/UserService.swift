//
//  UserService.swift
//  Data
//
//  Created by sanghyeon on 11/18/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import Domain
import Moya

public final class UserService {
    private let provider: BaseProvider<UserAPI>
    
    public init(provider: BaseProvider<UserAPI>) {
        self.provider = provider
    }
    
    func postLogin(id: String, pw: String) async throws -> AuthTokenDTO {
        try await provider.request(.login(id: id, pw: pw))
    }
    
    func getProfile() async throws -> UserDTO {
        try await provider.request(.profile)
    }
}
