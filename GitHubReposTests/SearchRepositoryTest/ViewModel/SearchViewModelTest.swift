//
//  ViewModel.swift
//  GitHubReposTests
//
//  Created by Saravana Ganesh L on 22/04/26.
//

import XCTest
@testable import GitHubRepos

@MainActor
final class SeachViewModelTest: XCTestCase {
    var viewModel: SearchViewModel!
    var mockUseCase: MockUseCase!
    
    override func setUp() {
        super.setUp()
        mockUseCase = MockUseCase()
        viewModel = SearchViewModel(mockUseCase)
    }
    
    func test_emptyQuery_shouldStayIdle() {
        viewModel.query = ""
        viewModel.onQueryChanged()
        
        XCTAssertEqual(viewModel.state, .idle)
    }
    
    func test_searchSuccess_shouldUpdateState() async {
        let repo = Repository(
            id: 1,
            name: "swift",
            description: "swift",
            stars: 10,
            ownerName: "User",
            avatarURL: ""
        )
        
        mockUseCase.result = .success([repo])
        
        viewModel.query = "swift"
        
        await viewModel.search()
        
        switch viewModel.state {
        case .success(let repos):
            XCTAssertEqual(repos.count, 1)
        default:
            XCTFail("Expected success state, got \(viewModel.state)")
        }
    }
}


