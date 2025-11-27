//
//  UserRepository.swift
//  Domain
//
//  Created by sanghyeon on 11/20/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation

public protocol UserRepository {
    func login(id: String, pw: String) async throws -> User
    func fetchProfile() async throws -> User
    func resetSession() async throws -> Void
}
