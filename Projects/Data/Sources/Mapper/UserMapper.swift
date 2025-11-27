//
//  UserMapper.swift
//  rxmvvm
//
//  Created by sanghyeon on 11/6/25.
//

import Foundation
import Domain

extension UserDTO {
    func toUser() -> User {
        return User(idx: self.idx,
                    name: self.name,
                    profile: self.profile.toData(),
                    email: self.email,
                    phone: self.phone,
                    experts: self.experts?.map({ $0.toExpert() })
        )
    }
}

extension ExpertDTO {
    func toExpert() -> Expert {
        return Expert(idx: self.idx,
                      job: self.job,
                      position: self.position,
                      officeName: self.officeName,
                      logo: self.logo.toData()
        )
    }
}
