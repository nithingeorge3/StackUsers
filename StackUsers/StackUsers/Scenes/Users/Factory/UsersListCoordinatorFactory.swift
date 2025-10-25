//
//  UsersListFactoryType.swift
//  StackUsers
//
//  Created by Nitin George on 25/10/2025.
//

import UIKit

protocol UsersListCoordinatorFactoryType {
    @MainActor static func make(navigation: UINavigationController) -> UsersListCoordinator
}

enum UsersListCoordinatorFactory: UsersListCoordinatorFactoryType {
    
    static func make(navigation: UINavigationController) -> UsersListCoordinator {
         UsersListCoordinator(navigation: navigation)
    }
}
