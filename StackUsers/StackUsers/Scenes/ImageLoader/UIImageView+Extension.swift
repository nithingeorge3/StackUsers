//
//  UIImageView+Extension.swift
//  StackUsers
//
//  Created by Nitin George on 25/10/2025.
//

import UIKit

private var imageTaskKey: UInt8 = 0
extension UIImageView {
    var currentImageTask: Task<Void, Never>? {
        get { objc_getAssociatedObject(self, &imageTaskKey) as? Task<Void, Never> }
        set { objc_setAssociatedObject(self, &imageTaskKey, newValue, .OBJC_ASSOCIATION_RETAIN_NONATOMIC) }
    }

    func setImage(url: URL?, placeholder: UIImage? = nil) {
        currentImageTask?.cancel()
        self.image = placeholder

        guard let url else { return }

        currentImageTask = Task { [weak self] in
            do {
                let img = try await ImageLoader.shared.image(for: url)
                guard !Task.isCancelled else { return }
                await MainActor.run { self?.image = img }
            } catch {
                // Optional: keep placeholder or set a fallback
            }
        }
    }
}
