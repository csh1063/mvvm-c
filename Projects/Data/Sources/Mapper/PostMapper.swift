//
//  PostMapper.swift
//  rxmvvm
//
//  Created by sanghyeon on 11/6/25.
//

import Foundation
import Domain

extension PostDTO {
    func toPost() -> Post {
        return Post(idx: self.idx,
                    author: self.author.toAuthor(),
                    medias: self.medias,
                    created: self.created,
                    publicType: self.publicType,
                    contents: self.contents,
                    likeCount: self.likeCount,
                    isLike: self.isLike,
                    likeName: self.likeName,
                    commentCount: self.commentCount)
    }
}

extension PostResponse {
    func toData() -> PostList {
        return PostList(
            list: self.list.map({ $0.toPost() }),
            hasNext: self.hasNext
        )
    }
}

extension AuthorDTO {
    func toAuthor() -> Author {
        return Author(idx: self.idx,
                      name: self.name,
                      profile: self.profile.toData(),
                      experts: self.experts?.map({ $0.toAuthorExpert() }))
    }
}

extension AuthorExpertDTO {
    func toAuthorExpert() -> AuthorExpert {
        return AuthorExpert(idx: self.idx,
                            logo: self.logo.toData(),
                            officeName: self.officeName)
    }
}
