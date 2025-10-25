//
//  AppCoordinator.swift
//  StackUsers
//
//  Created by Nitin George on 25/10/2025.
//

import UIKit

@MainActor
protocol Coordinator: AnyObject {
    func start()
}

final class AppCoordinator: Coordinator {
    private let window: UIWindow
    private let nav = UINavigationController()

    init(window: UIWindow) {
        self.window = window
    }

    func start() {
        window.rootViewController = nav
        window.makeKeyAndVisible()

        showUsersList()
    }

    private func showUsersList() {
        let usersCoordinator = UsersListCoordinatorFactory.make(navigation: nav)
        usersCoordinator.start()
    }
}
