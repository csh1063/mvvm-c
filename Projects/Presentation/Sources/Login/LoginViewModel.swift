//
//  LoginViewModel.swift
//  Presentation
//
//  Created by sanghyeon on 11/17/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//


import Foundation
import Combine
import Domain

@MainActor
public final class LoginViewModel {
    @Published var username: String? = ""
    @Published var password: String? = ""
    @Published private(set) var isLoading: Bool = false
    @Published private(set) var errorMessage: String?
    
    var onLoginSuccess: (() -> Void)?
    
    private let useCase: UserUseCase
    
    public init(useCase: UserUseCase) {
        self.useCase = useCase
    }
    
    func login() {
        isLoading = true
        
        guard let username = self.username, let password = password else {
            print("empty!!")
            return
        }
        
        print("username: \(username), password: \(password)")
        
        Task {
            do {
                let user = try await useCase.login(id: username, pw: password)
                print("welcome! \(user.name)")
                self.onLoginSuccess?()
            } catch {
                print("fail!")
            }
        }
        
//        DispatchQueue.global().asyncAfter(deadline: .now() + 1.5) {
//            DispatchQueue.main.async {
//                self.isLoading = false
//                if self.username == "test" && self.password == "1234" {
//                    self.onLoginSuccess?()
//                } else {
//                    self.errorMessage = "Invalid credentials"
//                }
//            }
//        }
    }
}
