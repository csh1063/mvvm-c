//
//  Author.swift
//  rxmvvm
//
//  Created by sanghyeon on 11/6/25.
//

// Author.swift
import Foundation

public struct User {
    public let idx: Int
    public let name: String
    public let profile: ImageData
    public let email: String
    public let phone: String
    public let experts: [Expert]?
    
    public init(idx: Int, name: String, profile: ImageData, email: String, phone: String, experts: [Expert]?) {
        self.idx = idx
        self.name = name
        self.profile = profile
        self.email = email
        self.phone = phone
        self.experts = experts
    }
}

public struct Expert {
    public let idx: Int
    public let job: String
    public let position: String
    public let officeName: String
    public let logo: ImageData
    
    public init(idx: Int, job: String, position: String, officeName: String, logo: ImageData) {
        self.idx = idx
        self.job = job
        self.position = position
        self.officeName = officeName
        self.logo = logo
    }
}
