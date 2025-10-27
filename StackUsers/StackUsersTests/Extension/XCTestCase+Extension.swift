//
//  XCTestCase+Extension.swift
//  StackUsers
//
//  Created by Nitin George on 27/10/2025.
//

import XCTest
import Combine

extension XCTestCase {
    func awaitFirstValue<P: Publisher>(
        from publisher: P,
        timeout: TimeInterval = 1.0
    ) -> P.Output? where P.Failure == Never {
        let exp = expectation(description: "awaitFirstValue")
        var cancellable: AnyCancellable?
        var value: P.Output?

        cancellable = publisher.first().sink { val in
            value = val
            exp.fulfill()
        }

        wait(for: [exp], timeout: timeout)
        cancellable?.cancel()
        return value
    }
}
