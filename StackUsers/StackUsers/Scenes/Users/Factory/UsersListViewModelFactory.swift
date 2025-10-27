//
//  UsersListViewModelFactoryType.swift
//  StackUsers
//
//  Created by Nitin George on 25/10/2025.
//


protocol UsersListViewModelFactoryType {
    @MainActor static func make(stackUserService: StackUserServiceType, followRepository: FollowRepositoryType) -> UsersListViewModelType
}

enum UsersListViewModelFactory: UsersListViewModelFactoryType {
    
    static func make(
        stackUserService: StackUserServiceType,
        followRepository: FollowRepositoryType
    ) -> any UsersListViewModelType {
        UsersListViewModel(
            stackUserService: stackUserService,
            followRepository: followRepository
        )
    }
}
