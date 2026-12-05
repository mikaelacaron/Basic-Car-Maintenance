//
//  SettingsViewModelTests.swift
//  Basic-Car-Maintenance-Tests
//
//  https://github.com/mikaelacaron/Basic-Car-Maintenance
//  See LICENSE for license information.
//

import Foundation
import Testing
@testable import Basic_Car_Maintenance

struct SettingsViewModelTests {

    @Test func sortedContributors_whenContributorsNil_returnsEmptyArray() {
        let sut = makeSUT(contributors: nil)

        #expect(sut.sortedContributors.isEmpty)
    }

    @Test func sortedContributors_whenContributorsEmpty_returnsEmptyArray() {
        let sut = makeSUT(contributors: [])

        #expect(sut.sortedContributors.isEmpty)
    }

    @Test func sortedContributors_sortsByContributionsDescending() {
        let sut = makeSUT(contributors: [
            Contributor(login: "bob", id: 2, nodeID: "node2", avatarURL: "", url: "", htmlURL: "", contributions: 5),
            Contributor(login: "alice", id: 1, nodeID: "node1", avatarURL: "", url: "", htmlURL: "", contributions: 10),
            Contributor(login: "charlie", id: 3, nodeID: "node3", avatarURL: "", url: "", htmlURL: "", contributions: 20),
        ])

        let sorted = sut.sortedContributors

        #expect(sorted.count == 3)
        #expect(sorted[0].login == "charlie")
        #expect(sorted[1].login == "alice")
        #expect(sorted[2].login == "bob")
    }

    @Test func sortedContributors_whenContributionsEqual_sortsByLoginAlphabetically() {
        let sut = makeSUT(contributors: [
            Contributor(login: "charlie", id: 3, nodeID: "node3", avatarURL: "", url: "", htmlURL: "", contributions: 10),
            Contributor(login: "alice", id: 1, nodeID: "node1", avatarURL: "", url: "", htmlURL: "", contributions: 10),
            Contributor(login: "bob", id: 2, nodeID: "node2", avatarURL: "", url: "", htmlURL: "", contributions: 10),
        ])

        let sorted = sut.sortedContributors

        #expect(sorted.count == 3)
        #expect(sorted[0].login == "alice")
        #expect(sorted[1].login == "bob")
        #expect(sorted[2].login == "charlie")
    }

    // MARK: - Helpers

    private func makeSUT(contributors: [Contributor]?) -> SettingsViewModel {
        let authenticationViewModel = AuthenticationViewModel()
        let sut = SettingsViewModel(authenticationViewModel: authenticationViewModel)
        sut.contributors = contributors
        return sut
    }
}
