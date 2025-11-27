//
//  UserAPI.swift
//  Data
//
//  Created by sanghyeon on 11/18/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import Moya

public enum UserAPI: BaseAPI {
    
    case login(id: String, pw: String)
    case profile
    
    public var path: String {
        switch self {
        case .login: return "/login"
        case .profile: return "/profile"
        }
    }
    
    public var method: Moya.Method {
        switch self {
        default:
            return .post
        }
    }
    
    public var parameters: [String: Any] {
        switch self {
        case .login(let id, let pw):
            return ["userId": id, "password": pw]
        case .profile: return [:]
        }
    }
    
    public var task: Task {
        switch self {
        default:
            return .requestParameters(parameters: parameters, encoding: JSONEncoding.default)
        }
    }
    
    public var requiresAuth: Bool {
        switch self {
        case .login:
            return false
        case .profile:
            return true
        }
    }
    
//    var sampleData: Data {
//        switch self {
//        case .splashImage:
//            let dict: [String: Any] = [
//                "imageUrl": "https://picsum.photos/400/400"
//            ]
//            return try! JSONSerialization.data(withJSONObject: dict, options: [])
//        }
//    }
}
