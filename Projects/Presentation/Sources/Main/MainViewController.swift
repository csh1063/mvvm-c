//
//  MainViewController.swift
//  Presentation
//
//  Created by sanghyeon on 11/17/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

//import UIKit
//import Combine
//import Domain
//
//final class MainViewController: UIViewController {
//    private let viewModel: MainViewModel
//    private var cancellables = Set<AnyCancellable>()
//    private var tableView = UITableView()
//    private var searchController = UISearchController()
//    
//    init(viewModel: MainViewModel) {
//        self.viewModel = viewModel
//        super.init(nibName: nil, bundle: nil)
//    }
//    
//    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
//    
//    override func viewDidLoad() {
//        super.viewDidLoad()
//        title = "Main"
//        view.backgroundColor = .systemBackground
//        
//        tableView.dataSource = self
//        view.addSubview(tableView)
//        tableView.frame = view.bounds
//        
//        searchController.searchResultsUpdater = self
//        navigationItem.searchController = searchController
//        
//        searchController.searchBar.searchTextField.textPublisher
//            .replaceNil(with: "")
//            .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
//            .removeDuplicates()
//            .receive(on: RunLoop.main)
//            .assign(to: \.searchText, on: viewModel)
//            .store(in: &cancellables)
//
//        
//        viewModel.$items
//            .receive(on: DispatchQueue.main)
//            .sink { [weak self] _ in
//                self?.tableView.reloadData()
//            }
//            .store(in: &cancellables)
//        
//        viewModel.loadPost()
//    }
//}
//
//extension MainViewController: UITableViewDataSource {
//    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        viewModel.items.count
//    }
//    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
//        let cell = UITableViewCell()
//        cell.textLabel?.text = viewModel.items[indexPath.row].contents
//        return cell
//    }
//}
//
//extension MainViewController: UITableViewDelegate {
//    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath) {
//        if indexPath.row == viewModel.items.count - 1 {
//            viewModel.loadNextPage()
//        }
//    }
//}
//
//extension MainViewController: UISearchResultsUpdating {
//    func updateSearchResults(for searchController: UISearchController) {
//        let query = searchController.searchBar.text
//        viewModel.loadPost()
//    }
//}

import UIKit
import Combine
import Domain

final class MainViewController: UIViewController {
    
    private let viewModel: MainViewModel
    private var cancellables = Set<AnyCancellable>()
    
    private let tableView = UITableView()
    private let button = UIButton()
    private let searchController = UISearchController()
    
    // Diffable Data Source
    private var dataSource: UITableViewDiffableDataSource<Int, Post>!
    
    // MARK: - Init
    init(viewModel: MainViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) { fatalError() }
    
    // MARK: - View Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
        configureDataSource()
        bindViewModel()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        self.viewModel.input.send(.willAppear)
    }
    
    private func setupViews() {
        view.backgroundColor = .systemBackground
        navigationItem.searchController = searchController
        navigationItem.title = "Main"
        
        tableView.delegate = self
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        view.addSubview(tableView)
        
        tableView.snp.makeConstraints { make in
            make.edges.equalTo(view)
        }
        
        button.setTitle("로그아웃", for: .normal)
        button.setTitleColor(.red, for: .normal)
        view.addSubview(button)
        
        button.snp.makeConstraints { make in
            make.trailing.equalTo(view)
            make.top.equalTo(view).offset(200)
            make.width.equalTo(120)
            make.height.equalTo(50)
        }
    }
    
    private func configureDataSource() {
        dataSource = UITableViewDiffableDataSource<Int, Post>(tableView: tableView) {
//            [weak self]
            tableView, indexPath, post in
//            guard let self = self
////                  let post = try? self.viewModel.output.items.value.first(where: { $0.id == post.idx })
//            else {
//                return UITableViewCell()
//            }
            let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
            cell.textLabel?.text = post.contents
            cell.detailTextLabel?.text = post.contents
            return cell
        }
    }
    
    private func bindViewModel() {
    
        viewModel.output.items
            .receive(on: RunLoop.main)
            .sink { [weak self] posts in
                var snapshot = NSDiffableDataSourceSnapshot<Int, Post>()
                snapshot.appendSections([0])
                snapshot.appendItems(posts.map { $0 })
                self?.dataSource.apply(snapshot, animatingDifferences: true)
            }
            .store(in: &cancellables)
        
        searchController.searchBar.searchTextField.textPublisher
            .debounce(for: .milliseconds(300), scheduler: RunLoop.main)
            .removeDuplicates()
            .sink { [weak self] text in
                self?.viewModel.input.send(.searchText(text ?? ""))
            }
            .store(in: &cancellables)
        
        button.publisher(for: .touchUpInside)
            .sink { [weak self] _ in
                self?.viewModel.input.send(.logout)
            }
            .store(in: &cancellables)
    }
}

// MARK: - UITableViewDelegate
extension MainViewController: UITableViewDelegate {
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let maxOffset = scrollView.contentSize.height - scrollView.frame.height
        if scrollView.contentOffset.y >= maxOffset {
            viewModel.input.send(.loadNextPage)
        }
    }
}
