//
//  MainViewModel.swift
//  Presentation
//
//  Created by sanghyeon on 11/17/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//
//
//import Combine
//import Domain
//import UIKit
//
//@MainActor
//public final class MainViewModel {
//    @Published var searchText: String = ""
//    @Published private(set) var items: [Post] = []
//    
//    private var currentPage: Int = 0
//    private var hasNext: Bool = false
//    
//    private var cancellables = Set<AnyCancellable>()
//    private let useCase: PostUseCase
//    
//    public init(useCase: PostUseCase) {
//        self.useCase = useCase
//    }
//    
//    func reload() {
//        self.loadPost()
//    }
//    
//    func loadNextPage() {
//        if self.hasNext {
//            self.loadPost(page: self.currentPage + 1)
//        }
//    }
//    
//    func loadPost(page: Int = 0) {
//        Task {
//            do {
//                let result = try await useCase.execute(query: searchText ?? "", page: page)
//                self.currentPage = page
//                
//                self.items = result.list
//                self.hasNext = result.hasNext
//            } catch {
//                print("Error: \(error)")
//            }
//        }
//    }
//}

import Foundation
import Combine
import Domain

@MainActor
public final class MainViewModel {
    
    // MARK: - Input
    public enum Input {
        case willAppear
        case searchText(String)
        case loadNextPage
        case reload
        case logout
    }
    
    // MARK: - Output
    public struct Output {
        public let items: AnyPublisher<[Post], Never>
        public let isLoading: AnyPublisher<Bool, Never>
        public let logout: AnyPublisher<Void, Never>
    }
    
    // MARK: - Properties
    private let useCase: PostUseCase
    private let userUseCase: UserUseCase
    
    private let itemsSubject = CurrentValueSubject<[Post], Never>([])
    private let isLoadingSubject = CurrentValueSubject<Bool, Never>(false)
    private let logoutSubject = PassthroughSubject<Void, Never>()
    
    private var currentPage = 0
    private var hasNext = false
    private var isLoading = false
    private var cancellables = Set<AnyCancellable>()
    
    // Input로 이벤트 받기
    public let input = PassthroughSubject<Input, Never>()
    
    public var output: Output {
        Output(items: itemsSubject.eraseToAnyPublisher(),
               isLoading: isLoadingSubject.eraseToAnyPublisher(),
               logout: logoutSubject.eraseToAnyPublisher())
    }
    
    private var currentQuery: String = ""
    
    // MARK: - Init
    public init(useCase: PostUseCase, userUseCase: UserUseCase) {
        self.useCase = useCase
        self.userUseCase = userUseCase
        
        bind()
    }
    
    // MARK: - Binding
    private func bind() {
        input.sink { [weak self] action in
            guard let self = self else { return }
            switch action {
            case .searchText(let query):
                self.currentQuery = query
                self.loadPosts(page: 0)
            case .willAppear, .reload:
                self.loadPosts(page: 0)
            case .loadNextPage:
                guard self.hasNext, !self.isLoading else { return }
                self.loadPosts(page: self.currentPage + 1)
            case .logout:
                self.logout()
            }
        }
        .store(in: &cancellables)
        
    }
    
    // MARK: - Load Posts
    private func loadPosts(page: Int) {
        isLoadingSubject.send(true)
        self.isLoading = true
        Task {
            defer {
                self.isLoadingSubject.send(false)
                self.isLoading = false
            }
            
            do {
                let result = try await useCase.execute(query: currentQuery, page: page)
                self.currentPage = page
                self.hasNext = result.hasNext
                
                if page == 0 {
                    self.itemsSubject.send(result.list)
                } else {
                    var oriList = self.itemsSubject.value
                    oriList.append(contentsOf: result.list)
                    self.itemsSubject.send(oriList)
                }
            } catch {
                print("Error:", error)
            }
        }
    }
    
    private func logout() {
        Task {
            print("reset!")
            try await userUseCase.resetSession()
            print("logout!")
            self.logoutSubject.send()
        }
    }
}
