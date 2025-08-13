//
//  LabResultRow.swift
//  Clinical Notes System
//
//  Created by Utsav Shah on 12/08/25.
//

import SwiftUI

struct LabResultRow: View {
    let result: LabResult
    var isAbnormal: Bool { !result.refRange.contains(result.value) }

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(result.name).bold()
                Text("Ref: \(format(range: result.refRange)) \(result.units)")
                    .font(.caption).foregroundColor(.secondary)
            }
            Spacer()
            VStack(alignment: .trailing) {
                Text(format(value: result.value))
                    .bold()
                    .foregroundColor(isAbnormal ? Color.red : Color.primary)
                Text(result.units).font(.caption).foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 8)
    }

    func format(range: ClosedRange<Double>) -> String {
        String(format: "%.1f - %.1f", range.lowerBound, range.upperBound)
    }
    func format(value: Double) -> String {
        if floor(value) == value { return String(format: "%.0f", value) }
        return String(format: "%.1f", value)
    }
}
