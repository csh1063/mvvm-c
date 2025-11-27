//
//  LoginCoordinator.swift
//  App
//
//  Created by sanghyeon on 11/17/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import UIKit

@MainActor
public final class LoginCoordinator: BaseCoordinator {
    private let container: AppDIContainerType
    private let window: UIWindow
    public var onFinish: (() -> Void)?

    public init(container: AppDIContainerType, window: UIWindow) {
        self.container = container
        self.window = window
    }

    public override func start() {
        let viewModel = container.makeLoginViewModel()
        let viewController = LoginViewController(viewModel: viewModel)

        viewModel.onLoginSuccess = { [weak self] in
            self?.onFinish?()
        }

        window.rootViewController = UINavigationController(rootViewController: viewController)
        window.makeKeyAndVisible()
    }
}
