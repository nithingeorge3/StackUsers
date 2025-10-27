//
//  UsersListViewModelTests.swift
//  StackUsersTests
//
//  Created by Nitin George on 25/10/2025.
//

import XCTest

@testable import StackUsers

@MainActor
final class UsersListViewModelTests: XCTestCase {

    private var viewModel: UsersListViewModelType!
    private var service: StackUserServiceType!
    private var followRepository: FollowRepositoryType!
    
    override func setUp() {
        super.setUp()
    }
    
    override func tearDown() {
        super.tearDown()
        viewModel = nil
        service = nil
        followRepository = nil
    }

    func test_fecthStackUsers_sussess() async throws {
        //arrange
        let bundle = Bundle(for: type(of: self))
        let repo = MockStackUserRepository(mode: .success(file: "StackUsers", bundle: bundle))
        service = MockStackUserService(repository: repo)
        followRepository = MockFollowRepository()
        
        viewModel = UsersListViewModel(
            stackUserService: service,
            followRepository: followRepository,
            formatReputation: { _ in "rep" }
        )
        
        //act
        await viewModel.loadUsers()
        
        // Assert
        XCTAssertEqual(viewModel.numberOfRows(), 2)
        guard let first = viewModel.row(at: 0) else {
            return XCTFail("Row missing")
        }
        
        let state = awaitFirstValue(from: viewModel.statePublisher)
        XCTAssertNotNil(state)

        if case .loaded? = state {
            XCTAssert(state == .loaded)
        } else {
            XCTFail("Expected .loaded, got \(String(describing: state))")
        }
        
        XCTAssertEqual(first.reputation, "rep")
    }

    func test_fecthStackUsers_empty() async throws {
        //arrange
        let repo = MockStackUserRepository(mode: .empty)
        service = MockStackUserService(repository: repo)
        followRepository = MockFollowRepository()
        
        viewModel = UsersListViewModel(
            stackUserService: service,
            followRepository: followRepository,
            formatReputation: { _ in "rep" }
        )
        
        //act
        await viewModel.loadUsers()
        
        // Assert
        XCTAssertEqual(viewModel.numberOfRows(), 0)
        
        let state = awaitFirstValue(from: viewModel.statePublisher)
        guard case let .empty(message)? = state else {
            return XCTFail("Expected .empty, got \(String(describing: state))")
        }
        XCTAssertFalse(message.isEmpty)
        XCTAssertEqual(message, "No satck users found")
    }
    
    func test_loadUsers_failure_error() async {
        let repo = MockStackUserRepository(mode: .error(DummyError()))
        service = MockStackUserService(repository: repo)
        followRepository = MockFollowRepository()
        
        viewModel = UsersListViewModel(
            stackUserService: service,
            followRepository: followRepository,
            formatReputation: { _ in "rep" }
        )
        
        await viewModel.loadUsers()
        
        XCTAssertEqual(viewModel.numberOfRows(), 0)
        let state = awaitFirstValue(from: viewModel.statePublisher)
        guard case let .error(message)? = state else {
            return XCTFail("Expected .error, got \(String(describing: state))")
        }
        XCTAssertFalse(message.isEmpty)
        XCTAssertEqual(message, "server error, please try again")
    }
    
    func test_didTapFollow() async {
        //arrange
        let bundle = Bundle(for: type(of: self))
        let repo = MockStackUserRepository(mode: .success(file: "StackUsers", bundle: bundle))
        service = MockStackUserService(repository: repo)
        followRepository = MockFollowRepository()
        
        viewModel = UsersListViewModel(
            stackUserService: service,
            followRepository: followRepository,
            formatReputation: { _ in "rep" }
        )
        
          await viewModel.loadUsers()
          guard let first = viewModel.row(at: 0) else { return XCTFail("no data") }

          // Act
          viewModel.didTapFollow(userID: first.id)

          // Assert VM state updated
          guard let updated = viewModel.row(at: 0) else { return XCTFail("no data") }
          XCTAssertTrue(updated.isFollowed)

          // Assert
          XCTAssertTrue(followRepository.isFollowed(first.id))

          //unfollow
          viewModel.didTapFollow(userID: first.id)

          // Assert unfollow persisted
          XCTAssertFalse(viewModel.row(at: 0)!.isFollowed)
          XCTAssertFalse(followRepository.isFollowed(first.id))
      }
}
