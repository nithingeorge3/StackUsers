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
    case loaded
    case empty(message: String)
    case error(message: String)
}

@MainActor
protocol UsersListViewModelType: AnyObject {
    var statePublisher: AnyPublisher<UsersListState, Never> { get }
    
    func loadUsers()
    func retry()
    func numberOfRows() -> Int
    func row(at index: Int) -> StackUser?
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
        state = .loaded
        let url = URL(string: "https://www.gravatar.com/avatar/6d8ebb117e8d83d74ea95fbdd0f87e13?s=256&d=identicon&r=PG") ?? nil
        users = [
            StackUser(
                id: 100,
                name: "user1",
                reputationText: "helloo",
                profileImageURL: nil,
                isFollowed: false,
                locationText: "redhill",
                gold: 1,
                silver: 1,
                bronze: 1,
                lastActiveText: nil
            )
        ]
    }

    func retry() {
        loadUsers()
    }

    func numberOfRows() -> Int {
        users.count
    }

    func row(at index: Int) -> StackUser? {
        guard index >= 0 && index < users.count else { return nil }
        return users[index]
    }

    func didTapFollow(userID: Int) {
        if let index = users.firstIndex(where: { $0.id == userID }) {
            users[index].isFollowed.toggle()
        }
    }

    private func rebuildRows() {
        //logic
    }
}
