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
        let dx = max((minSize.width  - bounds.width)  / 2, 0)
        let dy = max((minSize.height - bounds.height) / 2, 0)
        let larger = bounds.insetBy(dx: -dx, dy: -dy)
        return larger.contains(point)
    }
}

final class UserCell: UITableViewCell {
    static let reuseID = "UserCell"
    var onFollowTapped: (() -> Void)?

    // UI
    private let profileImageView = UIImageView()
    private let nameLabel = UILabel()
    private let subLabel = UILabel()
    private let textStack = UIStackView()
    private let rowStack  = UIStackView()
    private let followButton = TappableButton(type: .system)

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setup()
    }
    required init?(coder: NSCoder) { fatalError() }

    private func setup() {
        selectionStyle = .none
        contentView.preservesSuperviewLayoutMargins = true
        contentView.backgroundColor = UIColor.lightGray.withAlphaComponent(0.3)

        /// Avatar
        profileImageView.translatesAutoresizingMaskIntoConstraints = false
        profileImageView.layer.cornerRadius = 8
        profileImageView.clipsToBounds = true
        profileImageView.contentMode = .scaleAspectFill
        profileImageView.backgroundColor = .clear

        /// Labels
        nameLabel.font = .preferredFont(forTextStyle: .headline)
        nameLabel.textColor = .label
        nameLabel.numberOfLines = 1

        subLabel.font = .preferredFont(forTextStyle: .subheadline)
        subLabel.textColor = .secondaryLabel
        subLabel.numberOfLines = 1

        textStack.axis = .vertical
        textStack.alignment = .fill
        textStack.spacing = 4
        textStack.addArrangedSubview(nameLabel)
        textStack.addArrangedSubview(subLabel)

        // Row stack (image + texts)
        rowStack.axis = .horizontal
        rowStack.alignment = .top
        rowStack.spacing = 12
        rowStack.translatesAutoresizingMaskIntoConstraints = false
        rowStack.addArrangedSubview(profileImageView)
        rowStack.addArrangedSubview(textStack)

        /// follow button
        followButton.translatesAutoresizingMaskIntoConstraints = false
        followButton.addTarget(self, action: #selector(followTapped), for: .touchUpInside)

        // Layout
        contentView.addSubview(rowStack)
        contentView.addSubview(followButton)

        NSLayoutConstraint.activate([
            // Row content pinned to margins
            rowStack.topAnchor.constraint(equalTo: contentView.layoutMarginsGuide.topAnchor),
            rowStack.leadingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.leadingAnchor),
            rowStack.trailingAnchor.constraint(lessThanOrEqualTo: followButton.leadingAnchor, constant: -8),
            rowStack.bottomAnchor.constraint(equalTo: contentView.layoutMarginsGuide.bottomAnchor),

            /// Full-height square image
            profileImageView.topAnchor.constraint(equalTo: contentView.layoutMarginsGuide.topAnchor),
            profileImageView.bottomAnchor.constraint(equalTo: contentView.layoutMarginsGuide.bottomAnchor),
            profileImageView.widthAnchor.constraint(equalTo: profileImageView.heightAnchor),

            // Button pinned top-right
            followButton.topAnchor.constraint(equalTo: contentView.layoutMarginsGuide.topAnchor),
            followButton.trailingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.trailingAnchor)
        ])

        // Text should truncate before button
        followButton.setContentCompressionResistancePriority(.required, for: .horizontal)
        textStack.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
    }

    // MARK: - Configure
    func configure(with row: StackUser) {
        
        nameLabel.text = row.name
        if let loc = row.location, !loc.isEmpty {
            subLabel.text = loc
        }
        
        // Placeholder
        let placeholder = UIImage(systemName: "person.fill")?.withRenderingMode(.alwaysTemplate)
        profileImageView.tintColor = .secondaryLabel
        profileImageView.setImage(url: row.profileImageURL, placeholder: placeholder, failure: placeholder)

        applyFollowStyle(isFollowed: row.isFollowed, name: row.name)

        accessibilityLabel = row.name
    }

    private func applyFollowStyle(isFollowed: Bool, name: String) {
        var config = UIButton.Configuration.tinted()   // one style for both
        config.cornerStyle = .capsule
        config.contentInsets = NSDirectionalEdgeInsets(top: 4, leading: 10, bottom: 4, trailing: 10)

        var attrs = AttributeContainer()
        attrs.font = UIFont.preferredFont(forTextStyle: .footnote).with(weight: .semibold)

        if isFollowed {
            config.attributedTitle = AttributedString("Following", attributes: attrs)
            config.baseForegroundColor = .systemBackground
            config.baseBackgroundColor = .label
            followButton.accessibilityLabel = "Unfollow \(name)"
        } else {
            config.attributedTitle = AttributedString("Follow", attributes: attrs)
            config.baseForegroundColor = .label
            config.baseBackgroundColor = .clear     // tinted with clear bg looks like plain text chip
            followButton.accessibilityLabel = "Follow \(name)"
        }
        followButton.configuration = config
    }


    // MARK: - Actions

    @objc private func followTapped() {
        onFollowTapped?()
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        // keep placeholder rather than flashing empty
        let placeholder = UIImage(systemName: "person.fill")?.withRenderingMode(.alwaysTemplate)
        profileImageView.tintColor = .secondaryLabel
        profileImageView.setImage(url: nil, placeholder: placeholder)
        onFollowTapped = nil
    }
}
