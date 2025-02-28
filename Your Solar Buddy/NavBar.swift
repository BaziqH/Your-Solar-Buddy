//
//  NavBar.swift
//  Your Solar Buddy
//
//  Created by Baziq100 on 12/02/2025.
//

import UIKit

class NavBar: UIView {

    private let title_label: UILabel = {
        
        let nav_label = UILabel()
        nav_label.text = "Your Solar Buddy"
        nav_label.textColor = .white
        nav_label.font = UIFont.systemFont(ofSize: 35, weight: .bold)
        nav_label.textAlignment = .center
        nav_label.adjustsFontSizeToFitWidth = true
        nav_label.minimumScaleFactor = 0.9
        nav_label.numberOfLines = 2
        return nav_label
    }()
    
    private let stackView: UIStackView = {
        
        let stack = UIStackView()
        stack.axis = .horizontal
        stack.alignment = .center
        stack.distribution = .fillEqually
        return stack
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = UIColor.systemBlue.withAlphaComponent(0.8)
        
        stackView.addArrangedSubview(title_label)
        addSubview(stackView)
        
        let safeArea = safeAreaLayoutGuide
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            stackView.topAnchor.constraint(equalToSystemSpacingBelow: safeArea.topAnchor, multiplier: 0),
            // stackView.topAnchor.constraint(equalTo: safeArea.topAnchor),
            stackView.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -16),
            stackView.centerYAnchor.constraint(equalTo: centerYAnchor),
            stackView.heightAnchor.constraint(equalToConstant: 30)
            
        ])
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
}
