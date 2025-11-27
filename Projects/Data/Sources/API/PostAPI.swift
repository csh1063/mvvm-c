//
//  PostAPI.swift
//  Data
//
//  Created by sanghyeon on 11/18/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import Moya

public enum PostAPI: BaseAPI {
    case posts(query: String, page: Int)
    
    public var path: String {
        switch self {
        case .posts: return "/feedList"
        }
    }
    
    public var method: Moya.Method {
        switch self {
        default:
            return .get
        }
    }
    
    var parameters: [String: Any] {
        switch self {
        case .posts(let query, let page):
            return ["query": query, "page": page]
        }
    }
    
    public var task: Moya.Task {
        switch self {
//        case :
//            return Task.uploadMultipart(multipartBody)
//        case : return Task.requestJSONEncodable(data.map{$0.encodable()})
//        case : return Task.requestJSONEncodable(data.encodable())
        default:
            return .requestParameters(parameters: parameters, encoding: URLEncoding.default)
        }
    }
    
    public var sampleData: Data {
        switch self {
        case .posts:
            // build sample posts array (3 posts)
            let makeAuthor: (Int, String, String) -> [String: Any] = { idx, name, profile in
                return [
                    "idx": idx,
                    "name": name,
                    "profile": profile,
                    "expert": [
                        ["logo": "https://picsum.photos/60/60", "officeName": "이철헤어커커"]
                    ]
                ]
            }
            var posts: [[String: Any]] = []
            for i in 0..<10 {
                let author = makeAuthor(i, "김가가\(i)", "https://picsum.photos/seed/profile\(i)/80/80")
                let post: [String: Any] = [
                    "idx": i,
                    "author": author,
                    "medias": (0..<3).map { _ in "https://picsum.photos/seed/media\(i)/200/200" },
                    "created": "2020-06-10T14:12:24+0900",
                    "publicType": "all",
                    "contents": "게시글 내용 예시 \(i) — 가나다라마바사아자차카타파하".padding(toLength: 120, withPad: "가나다", startingAt: 0),
                    "likeCount": Int.random(in: 0...1000),
                    "isLike": Bool.random(),
                    "likeName": "현이",
                    "commentCount": Int.random(in: 0...500)
                ]
                posts.append(post)
            }
            
            var postList: [String: Any] = [:]
            postList["list"] = posts
            postList["hasNext"] = false
            
            return try! JSONSerialization.data(withJSONObject: postList, options: [])
        }
    }
}
