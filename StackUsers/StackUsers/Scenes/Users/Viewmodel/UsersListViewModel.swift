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
    
    func loadUsers() async
    
    func retry()async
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
    private let stackUserService: StackUserServiceType
    
    init(stackUserService: StackUserServiceType) {
        self.stackUserService = stackUserService
    }
    
    func loadUsers() async {
        state = .loading
        do {
            let userDomains = try await stackUserService.fetchStackUsers(page: 1, pageSize: 1)
            users = userDomains.map { StackUser(from: $0) }
            print(users.count)
            state = .loaded
            
        } catch {
            state = .error(message: "server error")// handle later
        }
    }

    func retry() async {
        await loadUsers()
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
