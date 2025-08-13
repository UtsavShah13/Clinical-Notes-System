//
//  NoteModel.swift
//  Clinical Notes System
//
//  Created by Utsav Shah on 12/08/25.
//

import Foundation

struct LabResult: Identifiable {
    let id = UUID()
    let name: String
    var value: Double
    let units: String
    let refRange: ClosedRange<Double>
}
