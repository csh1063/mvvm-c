//
//  PostRepository.swift
//  Domain
//
//  Created by sanghyeon on 11/17/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

public protocol PostRepository {
    func fetchItems(query: String, page: Int) async throws -> PostList
}
