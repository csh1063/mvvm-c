//
//  SplashViewController.swift
//  Presentation
//
//  Created by sanghyeon on 11/17/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import UIKit
import Combine
import Kingfisher
import SnapKit

final class SplashViewController: UIViewController {
    
    private var imageView: UIImageView = UIImageView()
    private let viewModel: SplashViewModel
    
    private var cancellables = Set<AnyCancellable>()
    
    init(viewModel: SplashViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) { fatalError("init(coder:) has not been implemented") }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupViews()
        bindViewModel()
        viewModel.input.send(.start)
    }
    
    private func setupViews() {
        
        view.backgroundColor = .systemBlue
        
        let label = UILabel()
        label.text = "Splash Screen"
        label.textColor = .white
        label.font = .boldSystemFont(ofSize: 24)
        label.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(label)
        label.snp.makeConstraints { make in
            make.centerX.equalTo(self.view)
            make.centerY.equalTo(self.view).offset(-24)
        }
        
        imageView.contentMode = .scaleAspectFit
        view.addSubview(imageView)
        imageView.snp.makeConstraints { make in
            make.top.equalTo(label.snp.bottom).offset(12)
            make.left.right.equalTo(self.view)
            make.height.equalTo(200)
        }
    }
    
    private func bindViewModel() {
        
        viewModel.output.imageUrl
            .receive(on: DispatchQueue.main)
            .sink { [weak self] urlString in
                if let url = URL(string: urlString) {
                    self?.imageView.kf.setImage(with: url)
                }
            }
            .store(in: &cancellables)
        
        imageView.tapPublisher()
            .sink { _ in
                self.viewModel.input.send(.tapImage)
            }
            .store(in: &cancellables)
    }
}
