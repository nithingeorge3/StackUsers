//
//  UsersListFactoryType.swift
//  StackUsers
//
//  Created by Nitin George on 25/10/2025.
//

import UIKit

protocol UsersListViewFactoryType {
    static func make(viewModel: UsersListViewModelType) -> UIViewController
}

enum UsersListViewFactory: UsersListViewFactoryType {
    static func make(viewModel: UsersListViewModelType) -> UIViewController {

        return UsersListViewController(viewModel: viewModel)
    }
}
