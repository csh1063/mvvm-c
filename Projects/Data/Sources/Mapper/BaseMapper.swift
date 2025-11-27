//
//  BaseMapper.swift
//  rxmvvm
//
//  Created by sanghyeon on 11/9/25.
//

import Foundation
import Domain

extension ImageDTO {
    func toData() -> ImageData {
        return ImageData(
            idx: self.idx,
            thumb: self.thumb,
            normal: self.normal,
            origin: self.origin,
            width: self.width,
            height: self.height
        )
    }
}
