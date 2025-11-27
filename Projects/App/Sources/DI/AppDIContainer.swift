//
//  AppDIContainer.swift
//  App
//
//  Created by sanghyeon on 11/17/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Presentation
import Domain
import Data

@MainActor
final class AppDIContainer: AppDIContainerType {
    private let tokenRepository: TokenRepository
    
    init(tokenRepository: TokenRepository) {
        self.tokenRepository = tokenRepository
    }
    
    func makeAuthPlugin() -> AuthPlugin {
        AuthPlugin(tokenRepo: self.tokenRepository)
    }
    
    func makeProvider<T>(stub: Bool = false) -> BaseProvider<T> {
        if stub {
            return BaseProvider<T>(
                stubClosure: BaseProvider.immediatelyStub,
                plugins: [makeAuthPlugin()]
            )
        } else {
            return BaseProvider<T>(plugins: [makeAuthPlugin()])
        }
    }
    
    // MARK: - Splash
    func makeSplashService() -> SplashService {
        SplashService(provider: makeProvider())
    }
    
    func makeSplashRepository() -> DefaultSplashRepository {
        DefaultSplashRepository(service: makeSplashService())
    }
    
    func makeSplashUseCase() -> DefaultSplashUseCase {
        DefaultSplashUseCase(repository: makeSplashRepository())
    }
    
    func makeSplashViewModel() -> SplashViewModel {
        SplashViewModel(useCase: makeSplashUseCase())
    }
    
    // MARK: - Login
    func makeUserService() -> UserService {
        UserService(provider: makeProvider())
    }
    
    func makeUserRepository() -> DefaultUserRepository {
        DefaultUserRepository(service: makeUserService(),
                              tokenRepository: self.tokenRepository)
    }
    
    func makeUserUseCase() -> DefaultUserUseCase {
        DefaultUserUseCase(repository: makeUserRepository())
    }

    func makeLoginViewModel() -> LoginViewModel {
        LoginViewModel(useCase: makeUserUseCase())
    }

    // MARK: - Main
    func makePostService() -> PostService {
        PostService(provider: makeProvider())
    }
    
    func makePostRepository() -> DefaultPostRepository {
        DefaultPostRepository(service: makePostService())
    }
    
    func makePostUseCase() -> DefaultPostUseCase {
        DefaultPostUseCase(repository: makePostRepository())
    }
    func makeMainViewModel() -> MainViewModel {
        MainViewModel(useCase: makePostUseCase(), userUseCase: makeUserUseCase())
    }
}
