//
//  UIImageView+Extension.swift
//  StackUsers
//
//  Created by Nitin George on 25/10/2025.
//

import UIKit

@MainActor
private enum AssociatedKeys {
    static var imageTaskKey: UInt8 = 0
}

extension UIImageView {
    private var currentImageTask: Task<Void, Never>? {
        get { objc_getAssociatedObject(self, &AssociatedKeys.imageTaskKey) as? Task<Void, Never> }
        set { objc_setAssociatedObject(self, &AssociatedKeys.imageTaskKey, newValue, .OBJC_ASSOCIATION_RETAIN_NONATOMIC) }
    }

    func setImage(url: URL?, placeholder: UIImage? = nil, failure: UIImage? = nil) {
        // cancel any live task
        currentImageTask?.cancel()
        currentImageTask = nil

        self.image = placeholder

        guard let url else { return }

        currentImageTask = Task { [weak self] in
            do {
                let img = try await ImageLoader.shared.image(for: url)
                guard !Task.isCancelled else { return }
                await MainActor.run { self?.image = img }
            } catch {
                guard !Task.isCancelled else { return }
                await MainActor.run { self?.image = failure ?? placeholder }
            }
        }
    }
}
