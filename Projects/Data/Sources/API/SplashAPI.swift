//
//  SplashAPI.swift
//  Data
//
//  Created by sanghyeon on 11/18/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import Moya

public enum SplashAPI: BaseAPI {
    
    case splashImage
    case authCheck
    
    public var path: String {
        switch self {
        case .splashImage: return "/splash/init"
        case .authCheck: return "/splash/authCheck"
        }
    }
    
    public var method: Moya.Method {
        switch self {
        default:
            return .get
        }
    }
    
    public var parameters: [String: Any] {
        switch self {
        default: return [:]
        }
    }
    
    public var task: Task {
        switch self {
        default:
            return .requestParameters(parameters: parameters, encoding: URLEncoding.default)
        }
    }
    
//    public var sampleData: Data {
//        switch self {
//        case .splashImage:
//            let dict: [String: Any] = [
//                "imageUrl": "https://picsum.photos/400/400"
//            ]
//            return try! JSONSerialization.data(withJSONObject: dict, options: [])
//        }
//    }
    
    public var requiresAuth: Bool {
        switch self {
        case .splashImage: return false
        case .authCheck: return true
        }
    }
}
