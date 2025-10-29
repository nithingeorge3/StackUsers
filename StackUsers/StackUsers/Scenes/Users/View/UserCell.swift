//
//  UserCell.swift
//  StackUsers
//
//  Created by Nitin George on 25/10/2025.
//

import UIKit

final class TappableButton: UIButton {
    override func point(inside point: CGPoint, with event: UIEvent?) -> Bool {
        let minSize = CGSize(width: 44, height: 44)
        let horizontalExpansion = max((minSize.width  - bounds.width)  / 2, 0)
        let verticalExpansion = max((minSize.height - bounds.height) / 2, 0)
        return bounds.insetBy(dx: -horizontalExpansion, dy: -verticalExpansion).contains(point)
    }
}

final class UserCell: UITableViewCell {
    static let reuseID = "UserCell"
    var onFollowTapped: (() -> Void)?

    private let profileImageView = UIImageView()
    private let nameLabel = UILabel()
    private let subLabel = UILabel()
    private let topRowStack = UIStackView()
    private let contentStack = UIStackView()
    private let rowStack  = UIStackView()
    private let followButton = TappableButton(type: .system)

    private lazy var followMinWidthConstraint: NSLayoutConstraint = {
        let constraint = followButton.widthAnchor.constraint(greaterThanOrEqualToConstant: 0)
        constraint.isActive = true
        return constraint
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setup()
    }
    
    required init?(coder: NSCoder) {
        fatalError()
    }

    private func setup() {
        selectionStyle = .none
        preservesSuperviewLayoutMargins = false
        separatorInset = UIEdgeInsets(top: 0, left: 16, bottom: 0, right: 16)

        contentView.backgroundColor = .secondarySystemBackground

        // image
        profileImageView.translatesAutoresizingMaskIntoConstraints = false
        profileImageView.layer.cornerRadius = 8
        profileImageView.clipsToBounds = true
        profileImageView.contentMode = .scaleAspectFill
        profileImageView.backgroundColor = .tertiarySystemFill
        NSLayoutConstraint.activate([
            profileImageView.widthAnchor.constraint(equalToConstant: 56),
            profileImageView.heightAnchor.constraint(equalToConstant: 56)
        ])

        // label
        nameLabel.font = .preferredFont(forTextStyle: .headline)
        nameLabel.textColor = .label
        nameLabel.numberOfLines = 1

        subLabel.font = .preferredFont(forTextStyle: .subheadline)
        subLabel.textColor = .secondaryLabel
        subLabel.numberOfLines = 0
        subLabel.lineBreakMode = .byTruncatingTail

        followButton.translatesAutoresizingMaskIntoConstraints = false
        followButton.addTarget(self, action: #selector(followTapped), for: .touchUpInside)

        topRowStack.axis = .horizontal
        topRowStack.alignment = .center
        topRowStack.spacing = 8
        topRowStack.addArrangedSubview(nameLabel)
        topRowStack.addArrangedSubview(UIView())
        topRowStack.addArrangedSubview(followButton)

        // topRowStack & subLabel
        contentStack.axis = .vertical
        contentStack.alignment = .fill
        contentStack.spacing = 4
        contentStack.addArrangedSubview(topRowStack)
        contentStack.addArrangedSubview(subLabel)

        // image & contentStack
        rowStack.axis = .horizontal
        rowStack.alignment = .top
        rowStack.spacing = 12
        rowStack.translatesAutoresizingMaskIntoConstraints = false
        rowStack.addArrangedSubview(profileImageView)
        rowStack.addArrangedSubview(contentStack)

        contentView.addSubview(rowStack)
        NSLayoutConstraint.activate([
            rowStack.topAnchor.constraint(equalTo: contentView.layoutMarginsGuide.topAnchor),
            rowStack.leadingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.leadingAnchor),
            rowStack.trailingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.trailingAnchor),
            rowStack.bottomAnchor.constraint(equalTo: contentView.layoutMarginsGuide.bottomAnchor),
        ])

        nameLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        subLabel.setContentCompressionResistancePriority(.required, for: .horizontal)
        followButton.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
        followButton.setContentHuggingPriority(.defaultLow, for: .horizontal)

        ensureFollowMinWidth()
    }

    func configure(with row: StackUser) {
        nameLabel.text = row.name

        if let location = row.location, !location.isEmpty {
            subLabel.text = "\(row.reputation) * \(location)"
        } else {
            subLabel.text = row.reputation
        }

        let placeholder = UIImage(systemName: "person.fill")?.withRenderingMode(.alwaysTemplate)
        profileImageView.tintColor = .secondaryLabel
        profileImageView.setImage(url: row.profileImageURL, placeholder: placeholder, failure: placeholder)

        applyFollowStyle(isFollowed: row.isFollowed, name: row.name)
        
        followButton.accessibilityIdentifier = "userslist followButton"
        nameLabel.accessibilityIdentifier = "userslist nameLabel"
        
        accessibilityLabel = "\(row.name), reputation \(row.reputation)"
    }

    private func applyFollowStyle(isFollowed: Bool, name: String) {
        var config = UIButton.Configuration.tinted()
        config.cornerStyle = .capsule
        config.contentInsets = NSDirectionalEdgeInsets(top: 4, leading: 10, bottom: 4, trailing: 10)

        var attrs = AttributeContainer()
        attrs.font = UIFont.preferredFont(forTextStyle: .footnote).with(weight: .semibold)

        if isFollowed {
            config.attributedTitle = AttributedString("Following", attributes: attrs)
            config.baseForegroundColor = .black
            config.baseBackgroundColor = .label
            followButton.accessibilityLabel = "Unfollow \(name)"
        } else {
            config.attributedTitle = AttributedString("Follow", attributes: attrs)
            config.baseForegroundColor = .label
            config.baseBackgroundColor = .clear
            followButton.accessibilityLabel = "Follow \(name)"
        }
        followButton.configuration = config
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        let ph = UIImage(systemName: "person.fill")?.withRenderingMode(.alwaysTemplate)
        profileImageView.tintColor = .secondaryLabel
        profileImageView.setImage(url: nil, placeholder: ph)
        onFollowTapped = nil
    }

    private func ensureFollowMinWidth() {
        let title = "Following" as NSString
        let font = UIFont.preferredFont(forTextStyle: .footnote).with(weight: .semibold)
        let titleWidth = ceil(title.size(withAttributes: [.font: font]).width)
        followMinWidthConstraint.constant = titleWidth + 20
    }
}

//actions
extension UserCell {
    @objc private func followTapped() {
        onFollowTapped?()
    }
}

// ToDo: Extract to shared UI module when codebase scales
private extension UIFont {
    func with(weight: UIFont.Weight) -> UIFont {
        let desc = fontDescriptor.addingAttributes([.traits: [UIFontDescriptor.TraitKey.weight: weight]])
        return UIFont(descriptor: desc, size: pointSize)
    }
}
