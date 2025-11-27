//
//  ItemService.swift
//  Data
//
//  Created by sanghyeon on 11/17/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import Domain
import Moya

public final class PostService {
    private let provider: BaseProvider<PostAPI>
    
    public init(provider: BaseProvider<PostAPI>) {
        self.provider = provider
    }
    
    func fetchItems(query: String, page: Int) async throws -> PostResponse {
        try await provider.request(.posts(query: query, page: page))
    }
}

