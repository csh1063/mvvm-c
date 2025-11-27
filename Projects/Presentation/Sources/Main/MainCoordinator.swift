//
//  MainCoordinator.swift
//  App
//
//  Created by sanghyeon on 11/17/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import UIKit
import Combine

@MainActor
public final class MainCoordinator: BaseCoordinator {
    private let container: AppDIContainerType
    private let window: UIWindow
    public var logout = PassthroughSubject<Void, Never>()
    
    private var cancellables = Set<AnyCancellable>()
    
    public init(container: AppDIContainerType, window: UIWindow) {
        self.container = container
        self.window = window
    }

    public override func start() {
        let viewModel = container.makeMainViewModel()
        viewModel.output.logout
            .sink { [weak self] in
                self?.logout.send()
            }
            .store(in: &cancellables)
        let viewController = MainViewController(viewModel: viewModel)

        window.rootViewController = UINavigationController(rootViewController: viewController)
        window.makeKeyAndVisible()
    }
}
