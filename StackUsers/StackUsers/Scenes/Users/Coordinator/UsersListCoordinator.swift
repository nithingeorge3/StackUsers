//
//  UsersListCoordinator.swift
//  StackUsers
//
//  Created by Nitin George on 25/10/2025.
//

import UIKit

@MainActor
final class UsersListCoordinator: Coordinator {
    private let navigation: UINavigationController

    init(navigation: UINavigationController) {
        self.navigation = navigation
    }

    func start() {
        let viewModel = UsersListViewModelFactory.make()
        let view = UsersListViewFactory.make(viewModel: viewModel)
        navigation.setViewControllers([view], animated: true)
    }
}
