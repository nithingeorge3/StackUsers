//
//  UsersListViewModel.swift
//  StackUsers
//
//  Created by Nitin George on 25/10/2025.
//

import UIKit
import Combine

enum UsersListState: Equatable {
    case loading
    case content
    case empty(message: String)
    case error(message: String)
}

@MainActor
protocol UsersListViewModelType: AnyObject {
    var statePublisher: AnyPublisher<UsersListState, Never> { get }
    
    func loadUsers()
    func retry()
    func numberOfRows() -> Int
    func row(at index: Int) -> StackUser
    func didTapFollow(userID: Int)
}

final class UsersListViewModel: UsersListViewModelType, ObservableObject {

    @Published private var state: UsersListState = .loading
    var statePublisher: AnyPublisher<UsersListState, Never> {
        $state.eraseToAnyPublisher()
    }

    private var users: [StackUser] = []

    init() { }
    
    func loadUsers() {
        state = .loading
        users = [
            StackUser(id: 1, name: "user1", reputationText: "e", avatarURL: nil, isFollowed: false),
            StackUser(id: 2, name: "user2", reputationText: "e", avatarURL: nil, isFollowed: false)
        ]
    }

    func retry() { loadUsers() }

    func numberOfRows() -> Int {
        users.count
    }

    func row(at index: Int) -> StackUser {
        users[index] // handle force check
    }

    func didTapFollow(userID: Int) {
        //call
    }

    private func rebuildRows() {
        //logic
    }
}
