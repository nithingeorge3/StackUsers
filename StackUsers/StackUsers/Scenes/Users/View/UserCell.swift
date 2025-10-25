//
//  UserCell.swift
//  StackUsers
//
//  Created by Nitin George on 25/10/2025.
//

import UIKit

final class UserCell: UITableViewCell {
    static let reuseID = "UserCell"

    private let card = UIView()
    private let contentRow = UIStackView()
    private let leftColumn = UIStackView()
    private let titleLabel = UILabel()

    private static let chevConfig =
        UIImage.SymbolConfiguration(pointSize: 18, weight: .bold, scale: .medium)
    
    private let chevron = UIImageView(
        image: UIImage(systemName: "chevron.right", withConfiguration: chevConfig)
    )

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setup()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    private func setup() {
        backgroundColor = .clear
        contentView.backgroundColor = .clear
        selectionStyle = .none
        accessoryType = .none

        card.backgroundColor = .clear
        card.layer.cornerRadius = 14
        card.layer.borderWidth = 1
        card.layer.borderColor = UIColor.separator.cgColor
        card.layer.masksToBounds = true

        contentRow.axis = .horizontal
        contentRow.alignment = .center

        leftColumn.axis = .vertical
        leftColumn.spacing = 10
        leftColumn.isLayoutMarginsRelativeArrangement = true
        leftColumn.layoutMargins = .init(top: 14, left: 16, bottom: 14, right: 16)

        titleLabel.font = .systemFont(ofSize: 17, weight: .regular)
        titleLabel.textColor = .black
        titleLabel.numberOfLines = 2

        chevron.tintColor = .black
        chevron.setContentHuggingPriority(.required, for: .horizontal)

        contentView.addSubview(card)
        card.translatesAutoresizingMaskIntoConstraints = false

        card.addSubview(contentRow)
        contentRow.translatesAutoresizingMaskIntoConstraints = false

        leftColumn.addArrangedSubview(titleLabel)

        let spacer = UIView()
        contentRow.addArrangedSubview(leftColumn)
        contentRow.addArrangedSubview(spacer)
        contentRow.addArrangedSubview(chevron)

        NSLayoutConstraint.activate([
            card.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            card.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -8),
            card.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            card.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -16)
            ])
        
        NSLayoutConstraint.activate([
            contentRow.topAnchor.constraint(equalTo: card.topAnchor),
            contentRow.leadingAnchor.constraint(equalTo: card.leadingAnchor),
            contentRow.trailingAnchor.constraint(equalTo: card.trailingAnchor, constant: -12),
            contentRow.bottomAnchor.constraint(equalTo: card.bottomAnchor),
        ])
    }

    func configure(with user: StackUser) {
        titleLabel.text = user.name

        isAccessibilityElement = true
        accessibilityTraits = .button
        accessibilityLabel = [
            user.name
        ].joined(separator: ", ")
    }
}
