//
//  AppDIContainerType.swift
//  Presentation
//
//  Created by sanghyeon on 11/17/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

@MainActor
public protocol AppDIContainerType {
    func makeSplashViewModel() -> SplashViewModel
    func makeLoginViewModel() -> LoginViewModel
    func makeMainViewModel() -> MainViewModel
}
