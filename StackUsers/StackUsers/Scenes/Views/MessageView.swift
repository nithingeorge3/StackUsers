//
//  MessageView.swift
//  StackUsers
//
//  Created by Nitin George on 25/10/2025.
//

import UIKit

final class MessageView: UIView {
    
    private let messageLabel = UILabel()
    private let retryButton = UIButton(type: .system)
    
    var onButtonTap: (() -> Void)?
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        setup()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setup()
    }
    
    private func setup() {
        backgroundColor = .systemGray6
        layer.cornerRadius = 8
        
        //message
        messageLabel.textAlignment = .center
        messageLabel.numberOfLines = 0
        messageLabel.font = .systemFont(ofSize: 16, weight: .medium)
        messageLabel.textColor = .label
        
        //retry button
        var config = UIButton.Configuration.plain()
        config.title = "Retry"
        config.baseForegroundColor = .label
        config.contentInsets = NSDirectionalEdgeInsets(top: 10, leading: 20, bottom: 10, trailing: 20)
        
        retryButton.configuration = config
        retryButton.layer.borderColor = UIColor.systemGray.cgColor
        retryButton.layer.borderWidth = 1.5
        retryButton.layer.cornerRadius = 8
        retryButton.backgroundColor = .clear
        retryButton.titleLabel?.font = .systemFont(ofSize: 16, weight: .semibold)
        retryButton.addTarget(self, action: #selector(retryButtonTapped), for: .touchUpInside)
        retryButton.isHidden = true
        
        // Stack View
        let stack = UIStackView(arrangedSubviews: [messageLabel, retryButton])
        stack.axis = .vertical
        stack.spacing = 16
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false
        
        addSubview(stack)
        
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: topAnchor, constant: 24),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -20),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -24)
        ])
    }
    
    @objc private func retryButtonTapped() {
        onButtonTap?()
    }
    
    func show(message: String, buttonTitle: String? = nil) {
        messageLabel.text = message
        
        if let buttonTitle = buttonTitle {
            var config = retryButton.configuration
            config?.title = buttonTitle
            retryButton.configuration = config
            retryButton.isHidden = false
        } else {
            retryButton.isHidden = true
        }
    }
}
