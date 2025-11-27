//
//  SplashCoordinator.swift
//  App
//
//  Created by sanghyeon on 11/17/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import UIKit
import Combine

@MainActor
public final class SplashCoordinator: BaseCoordinator {
    private let container: AppDIContainerType
    private let window: UIWindow
    public var finished = PassthroughSubject<Bool, Never>()
    
    private var cancellables = Set<AnyCancellable>()
    
    public init(container: AppDIContainerType, window: UIWindow) {
        self.container = container
        self.window = window
    }

    public override func start() {
        let viewModel = container.makeSplashViewModel()
        viewModel.output.finished
            .sink { [weak self] isLogined in
                print("SplashCoordinator finished")
                self?.finished.send(isLogined)
            }
            .store(in: &cancellables)
        let viewController = SplashViewController(viewModel: viewModel)


        window.rootViewController = viewController
        window.makeKeyAndVisible()
    }
}
