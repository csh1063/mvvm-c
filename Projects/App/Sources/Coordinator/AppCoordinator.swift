//
//  AppCoordinator.swift
//  App
//
//  Created by sanghyeon on 11/17/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import UIKit
import Presentation
import Combine

final class AppCoordinator: BaseCoordinator {
    private let window: UIWindow
    private let container: AppDIContainerType
    
    private var cancellables = Set<AnyCancellable>()

    init(container: AppDIContainerType, window: UIWindow) {
        self.container = container
        self.window = window
    }

    override func start() {
        showSplash()
    }

    private func showSplash() {
        let splashCoordinator = SplashCoordinator(container: container, window: window)
        splashCoordinator.finished
            .sink { [weak self] isLogined in
                print("AppCoordinator finished")
                if isLogined {
                    self?.showMain()
                } else {
                    self?.showLogin()
                }
            }
            .store(in: &cancellables)
        start(coordinator: splashCoordinator)
    }

    private func showLogin() {
        let loginCoordinator = LoginCoordinator(container: container, window: window)
        loginCoordinator.onFinish = { [weak self] in
            self?.showMain()
        }
        start(coordinator: loginCoordinator)
    }

    private func showMain() {
        let mainCoordinator = MainCoordinator(container: container, window: window)
        mainCoordinator.logout
            .sink { [weak self] in
                self?.showSplash()
            }
            .store(in: &cancellables)
        start(coordinator: mainCoordinator)
    }
}
