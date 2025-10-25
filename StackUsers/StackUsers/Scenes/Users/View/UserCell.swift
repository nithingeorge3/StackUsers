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
    private let avatar = UIImageView()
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
        backgroundColor = .white

        // avatar — bigger, circular
        avatar.translatesAutoresizingMaskIntoConstraints = false
        avatar.layer.cornerRadius = 28 // 56/2
        avatar.clipsToBounds = true
        avatar.contentMode = .scaleAspectFill
        avatar.backgroundColor = .lightGray
        NSLayoutConstraint.activate([
            avatar.widthAnchor.constraint(equalToConstant: 56),
            avatar.heightAnchor.constraint(equalToConstant: 56)
        ])

        // labels
        nameLabel.font = .preferredFont(forTextStyle: .headline)
        nameLabel.textColor = .label
        nameLabel.numberOfLines = 1

        subLabel.font = .preferredFont(forTextStyle: .subheadline)
        subLabel.textColor = .secondaryLabel
        subLabel.numberOfLines = 1

        // vertical text stack
        textStack.axis = .vertical
        textStack.alignment = .fill
        textStack.spacing = 4
        textStack.addArrangedSubview(nameLabel)
        textStack.addArrangedSubview(subLabel)

        // row stack (avatar + texts), top-aligned so button can sit top-right
        rowStack.axis = .horizontal
        rowStack.alignment = .top
        rowStack.spacing = 12
        rowStack.translatesAutoresizingMaskIntoConstraints = false
        rowStack.addArrangedSubview(avatar)
        rowStack.addArrangedSubview(textStack)

        // follow button — small, plain, no border
        followButton.translatesAutoresizingMaskIntoConstraints = false
        followButton.titleLabel?.font = .preferredFont(forTextStyle: .footnote).with(weight: .semibold)
        followButton.contentEdgeInsets = UIEdgeInsets(top: 4, left: 8, bottom: 4, right: 8)
        followButton.addTarget(self, action: #selector(followTapped), for: .touchUpInside)

        // layout
        contentView.addSubview(rowStack)
        contentView.addSubview(followButton)

        NSLayoutConstraint.activate([
            // main content
            rowStack.topAnchor.constraint(equalTo: contentView.layoutMarginsGuide.topAnchor),
            rowStack.leadingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.leadingAnchor),
            rowStack.trailingAnchor.constraint(lessThanOrEqualTo: followButton.leadingAnchor, constant: -8),
            rowStack.bottomAnchor.constraint(equalTo: contentView.layoutMarginsGuide.bottomAnchor),

            // small button pinned top-right
            followButton.topAnchor.constraint(equalTo: contentView.layoutMarginsGuide.topAnchor),
            followButton.trailingAnchor.constraint(equalTo: contentView.layoutMarginsGuide.trailingAnchor)
        ])

        // text should truncate before colliding with the button
        followButton.setContentCompressionResistancePriority(.required, for: .horizontal)
        textStack.setContentCompressionResistancePriority(.defaultLow, for: .horizontal)
    }

    // MARK: - Configure
    func configure(with row: StackUser) {
        nameLabel.text = row.name
        if let loc = row.locationText, !loc.isEmpty {
            subLabel.text = "\(row.reputationText) • \(loc)"
        } else {
            subLabel.text = row.reputationText
        }

        // avatar
        avatar.setImage(url: row.avatarURL, placeholder: nil)

        applyFollowStyle(isFollowed: row.isFollowed)

        // a11y
        accessibilityLabel = "\(row.name), reputation \(row.reputationText)"
    }

    private func applyFollowStyle(isFollowed: Bool) {
        // No border; small plain text when not followed; tiny pill when following
        if isFollowed {
            followButton.setTitle("Following", for: .normal)
            followButton.backgroundColor = .label
            followButton.tintColor = .lightGray
            followButton.layer.cornerRadius = 12
            followButton.layer.borderWidth = 0
        } else {
            followButton.setTitle("Follow", for: .normal)
            followButton.backgroundColor = .clear
            followButton.tintColor = .label
            followButton.layer.cornerRadius = 0
            followButton.layer.borderWidth = 0
        }
    }

    @objc private func followTapped() { onFollowTapped?() }

    override func prepareForReuse() {
        super.prepareForReuse()
        avatar.image = nil
        onFollowTapped = nil
    }
}

private extension UIFont {
    func with(weight: UIFont.Weight) -> UIFont {
        let desc = fontDescriptor.addingAttributes([.traits: [UIFontDescriptor.TraitKey.weight: weight]])
        return UIFont(descriptor: desc, size: pointSize)
    }
}
