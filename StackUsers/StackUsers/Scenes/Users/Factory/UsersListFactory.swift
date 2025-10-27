//
//  UsersListFactoryType.swift
//  StackUsers
//
//  Created by Nitin George on 25/10/2025.
//

import UIKit

protocol UsersListViewFactoryType {
    @MainActor static func make(viewModel: UsersListViewModelType) -> UIViewController
}

enum UsersListViewFactory: UsersListViewFactoryType {
    @MainActor static func make(viewModel: UsersListViewModelType) -> UIViewController {
         UsersListViewController(viewModel: viewModel)
    }
}
