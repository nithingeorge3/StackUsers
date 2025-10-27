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
//        service = MockStackUserService(
//            repository: MockStackUserRepository(bundle: Bundle(for: type(of: self)), fileName: "StackUsers")
//        )
//
//        followRepository = MockFollowRepository()
//        
//        viewModel = UsersListViewModel(
//            stackUserService: service,
//            followRepository: followRepository,
//            formatReputation: { _ in "test" }
//        )
    }
    
    override func tearDown() {
        super.tearDown()
        viewModel = nil
        service = nil
        followRepository = nil
    }
    
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func test_fecthStackusers_sussess() async throws {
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
        XCTAssertEqual(first.reputation, "rep")
    }

    func test_fecthStackusers_empty() async throws {
        //arrange
        let bundle = Bundle(for: type(of: self))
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
    }
    
    func test_fecthStackusers_failure() async throws {
        // do we need to inject mockResponse(HTTPURLResponse) to MockStackUserRepository 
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
            formatReputation: { _ in "REP" }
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
