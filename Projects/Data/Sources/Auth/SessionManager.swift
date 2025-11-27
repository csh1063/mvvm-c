//
//  SessionManager.swift
//  Data
//
//  Created by sanghyeon on 11/3/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import Domain

public final class SessionManager {
    public static let shared = SessionManager() // 싱글톤 패턴 가능
    private init() {}

    private(set) var user: User?
    
    public func set(user: User) {
        self.user = user
    }

    public func clear() {
        user = nil
    }
    
    private func string(_ k: String) -> String {
        return UserDefaults.standard.string(forKey: k) ?? ""
    }

    private func set(_ v: Any, forK k: String) {
        switch v {
        case let v as String:
            if v == "" {
                UserDefaults.standard.removeObject(forKey: k)
            } else {
                UserDefaults.standard.set(v, forKey: k)
            }
        case let v as Int:
            if v == -1  {
                UserDefaults.standard.removeObject(forKey: k)
            } else {
                UserDefaults.standard.set(v, forKey: k)
            }
        case let v as Bool?:
            if let v = v {
                UserDefaults.standard.set(v, forKey: k)
            } else {
                UserDefaults.standard.removeObject(forKey: k)
            }
        default: break
        }
    }

}
