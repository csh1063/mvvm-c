//
//  MainCellView.swift
//  Presentation
//
//  Created by sanghyeon on 12/3/25.
//  Copyright © 2025 sanghyeon. All rights reserved.
//

import Foundation
import UIKit
import Domain

final class MainCellView: UITableViewCell {
    
    private let stackView = UIStackView()
    private let contentsLabel = UILabel()
    private let dateLabel = UILabel()
    
    private let authorStackView = UIStackView()
    private let nameLabel = UILabel()
    private let officeLabel = UILabel()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
    }
    
    required init?(coder: NSCoder) {
        fatalError("MainCellView init(coder:) has not been implemented")
    }
    
    private func setupView() {
        addSubview(stackView)
        
        stackView.addArrangedSubview(contentsLabel)
        stackView.addArrangedSubview(authorStackView)
        stackView.addArrangedSubview(dateLabel)
        
        authorStackView.addArrangedSubview(nameLabel)
        authorStackView.addArrangedSubview(officeLabel)
        
        stackView.spacing = 8
        stackView.axis = .vertical
        stackView.distribution = .fillProportionally
        
        authorStackView.spacing = 8
        authorStackView.axis = .horizontal
        authorStackView.distribution = .fillProportionally
        
        stackView.snp.makeConstraints { make in
            make.top.leading.equalTo(self).offset(20)
            make.bottom.trailing.equalTo(self).offset(-20)
        }
    }
    
    func setData(_ data: Post) {
        self.contentsLabel.text = data.contents
        self.nameLabel.text = data.author.name
        self.officeLabel.text = data.author.experts?.first?.officeName
        self.dateLabel.text = data.created
    }
}
