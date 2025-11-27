//
//  Base.swift
//  rxmvvm
//
//  Created by sanghyeon on 11/9/25.
//

import Foundation

public struct ImageData {
    public let idx: Int
    public let thumb: String
    public let normal: String
    public let origin: String
    public let width: Int
    public let height: Int
    
    public init(idx: Int, thumb: String, normal: String, origin: String, width: Int, height: Int) {
        self.idx = idx
        self.thumb = thumb
        self.normal = normal
        self.origin = origin
        self.width = width
        self.height = height
    }
}
