//
//  CVS_AssignmentTests.swift
//  CVS AssignmentTests
//
//  Created by Garry Fanata on 1/20/26.
//

import Testing
@testable import CVS_Assignment

struct CVS_AssignmentTests {

    @Test func example() async throws {
        // Write your test here and use APIs like `#expect(...)` to check expected conditions.
        
        // Given
        let isoString = "2026-01-20T18:48:46.250Z"

        #expect(isoString.formattedDate == "Jan 20, 2026")
    }

}
