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
    private let followRepository: FollowRepositoryType
    
    init(
        navigation: UINavigationController,
        stackUserService: StackUserServiceType,
        followRepository: FollowRepositoryType
    ) {
        self.navigation = navigation
        self.stackUserService = stackUserService
        self.followRepository = followRepository
    }

    func start() {
        let viewModel = UsersListViewModelFactory.make(
            stackUserService: stackUserService,
            followRepository: followRepository
        )
        let view = UsersListViewFactory.make(viewModel: viewModel)
        
        navigation.setViewControllers([view], animated: true)
    }
}
