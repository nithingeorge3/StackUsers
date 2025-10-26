//
//  UsersListViewModelFactoryType.swift
//  StackUsers
//
//  Created by Nitin George on 25/10/2025.
//


protocol UsersListViewModelFactoryType {
    @MainActor static func make(stackUserService: StackUserServiceType) -> UsersListViewModelType
}

enum UsersListViewModelFactory: UsersListViewModelFactoryType {
    
    static func make(stackUserService: StackUserServiceType) -> any UsersListViewModelType {
        UsersListViewModel(stackUserService: stackUserService)
    }
}
