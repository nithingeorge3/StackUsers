//
//  UsersListViewModelFactoryType.swift
//  StackUsers
//
//  Created by Nitin George on 25/10/2025.
//


protocol UsersListViewModelFactoryType {
    //inject service later
    @MainActor static func make() -> UsersListViewModelType
}

enum UsersListViewModelFactory: UsersListViewModelFactoryType {
    static func make() -> any UsersListViewModelType {
        UsersListViewModel()
    }
}