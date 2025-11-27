//
//  SplashViewModel.swift
//  Presentation
//
//  Created by sanghyeon on 11/17/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import Domain
import Combine

@MainActor
public final class SplashViewModel {
    
    // MARK: - Input
    enum Input {
        case start
        case tapImage
    }

    // MARK: - Output
    struct Output {
        let imageUrl: AnyPublisher<String, Never>
        let finished: AnyPublisher<Bool, Never>
    }
    
    let input = PassthroughSubject<Input, Never>()
    
    var output: Output
    
    // MARK: - Properties
    private let useCase: SplashUseCase
    
    // Subjects
    private let imageUrlSubject = CurrentValueSubject<String, Never>("")
    private let finishedSubject = PassthroughSubject<Bool, Never>()
    
    // Combine cancellables
    private var cancellables = Set<AnyCancellable>()

    // MARK: - Init
    public init(useCase: SplashUseCase) {
        self.useCase = useCase
        self.output = Output(
            imageUrl: imageUrlSubject.eraseToAnyPublisher(),
            finished: finishedSubject.eraseToAnyPublisher()
        )
        
        self.bind()
    }

    func bind() {
        input.sink { [weak self] input in
            switch input {
            case .start: self?.start()
            case .tapImage: self?.checkAuth()
            }
        }
        .store(in: &cancellables)
    }

    // MARK: - Private
    private func start() {
        Task { [weak self] in
            guard let self = self else { return }
            let imageUrl = try? await self.useCase.initSplash()
            self.imageUrlSubject.send(imageUrl ?? "")
//            self.finishedSubject.send()
        }
    }
    
    private func checkAuth() {
        Task { [weak self] in
            guard let self = self else { return }
            
            let result = try await self.useCase.authCheck()
            print("!!!")
            self.finishedSubject.send(result)
            print("@@@")
        }
    }
}
