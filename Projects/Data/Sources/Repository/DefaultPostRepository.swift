//
//  DefaultPostRepository.swift
//  Data
//
//  Created by sanghyeon on 11/17/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//


import Domain

public final class DefaultPostRepository: PostRepository {
    private let service: PostService
    
    public init(service: PostService) {
        self.service = service
    }
    
    public func fetchItems(query: String, page: Int) async throws -> PostList {
        let result = try await service.fetchItems(query: query, page: page)
        return result.toData()
    }
}
