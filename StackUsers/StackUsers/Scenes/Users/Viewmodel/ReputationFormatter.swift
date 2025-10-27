//
//  ReputationFormatter.swift
//  StackUsers
//
//  Created by Nitin George on 26/10/2025.
//

import Foundation

enum ReputationFormatter {
    static func short(_ value: Int) -> String {
        switch abs(value) {
        case 1_000_000...:
            let val = Double(value)/1_000_000
            return val.truncatingRemainder(dividingBy: 1) == 0 ? "\(Int(val))M" : String(format: "%.1fM", val)
        case 1_000...:
            let val = Double(value)/1_000
            return val.truncatingRemainder(dividingBy: 1) == 0 ? "\(Int(val))k" : String(format: "%.1fk", val)
        default:
            return NumberFormatter.localizedString(from: NSNumber(value: value), number: .decimal)
        }
    }
}
