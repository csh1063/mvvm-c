//
//  Post.swift
//  rxmvvm
//
//  Created by sanghyeon on 11/6/25.
//

import Foundation

public struct Post: Hashable {
    public let idx: Int
    public let author: Author
    public let medias: [String]?
    public let created: String
    public let publicType: String
    public let contents: String
    public let likeCount: Int
    public let isLike: Bool
    public let likeName: String?
    public let commentCount: Int
    
    public init(idx: Int, author: Author, medias: [String]?, created: String, publicType: String, contents: String, likeCount: Int, isLike: Bool, likeName: String?, commentCount: Int) {
        self.idx = idx
        self.author = author
        self.medias = medias
        self.created = created
        self.publicType = publicType
        self.contents = contents
        self.likeCount = likeCount
        self.isLike = isLike
        self.likeName = likeName
        self.commentCount = commentCount
    }
    
    public func hash(into hasher: inout Hasher) {
        hasher.combine(idx)
    }
    
    public static func == (lhs: Post, rhs: Post) -> Bool {
        return lhs.idx == rhs.idx
    }
}

public struct PostList {
    public let list: [Post]
    public let hasNext: Bool
    
    public init(list: [Post], hasNext: Bool) {
        self.list = list
        self.hasNext = hasNext
    }
}

public struct Author: Hashable {
    public let idx: Int
    public let name: String
    public let profile: ImageData
    public let experts: [AuthorExpert]?
    
    public init(idx: Int, name: String, profile: ImageData, experts: [AuthorExpert]?) {
        self.idx = idx
        self.name = name
        self.profile = profile
        self.experts = experts
    }
    
    public func hash(into hasher: inout Hasher) {
        hasher.combine(idx)
    }
    
    public static func == (lhs: Author, rhs: Author) -> Bool {
        return lhs.idx == rhs.idx
    }
}

public struct AuthorExpert: Hashable {
    public let idx: Int
    public let logo: ImageData
    public let officeName: String
    
    public init(idx: Int, logo: ImageData, officeName: String) {
        self.idx = idx
        self.logo = logo
        self.officeName = officeName
    }
    
    public func hash(into hasher: inout Hasher) {
        hasher.combine(idx)
    }
    
    public static func == (lhs: AuthorExpert, rhs: AuthorExpert) -> Bool {
        return lhs.idx == rhs.idx
    }
}
