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
    private let followRepository: FollowRepositoryType
    private let formatReputation: (Int) -> String
    
    init(
        stackUserService: StackUserServiceType,
        followRepository: FollowRepositoryType,
        formatReputation: @escaping (Int) -> String = ReputationFormatter.short) {
            self.stackUserService = stackUserService
            self.followRepository = followRepository
            self.formatReputation = formatReputation
    }
    
    func loadUsers() async {
        state = .loading
        do {
            let userDomains = try await stackUserService.fetchStackUsers(
                page: 1,
                pageSize: Constants.StackUser.pageSize
            )
            users = userDomains.map { domain in
                StackUser(
                  id: domain.id,
                  name: domain.name,
                  profileImageURL: domain.profileImageURL,
                  isFollowed: followRepository.isFollowed(domain.id),
                  location: domain.location,
                  reputation: formatReputation(domain.reputation)
                )
            }
            print(users.count)
            state = users.isEmpty ? .empty(message: String(localized: "users.empty")) : .loaded
            
        } catch {
            state = .error(message: String(localized: "users.error"))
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
        guard let index = users.firstIndex(where: { $0.id == userID }) else { return }
        users[index].isFollowed.toggle()
        users[index].isFollowed ? followRepository.follow(userID) : followRepository.unfollow(userID)
        state = .loaded
    }
}
