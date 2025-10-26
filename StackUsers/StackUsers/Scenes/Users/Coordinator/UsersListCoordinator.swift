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
    private let stackUserService: StackUserServiceType
    
    init(
        navigation: UINavigationController,
        stackUserService: StackUserServiceType
    ) {
        self.navigation = navigation
        self.stackUserService = stackUserService
    }

    func start() {
        let viewModel = UsersListViewModelFactory.make(
            stackUserService: stackUserService
        )
        let view = UsersListViewFactory.make(viewModel: viewModel)
        
        navigation.setViewControllers([view], animated: true)
    }
}
