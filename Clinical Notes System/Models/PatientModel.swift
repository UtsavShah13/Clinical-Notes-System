//
//  NoteModel.swift
//  Clinical Notes System
//
//  Created by Utsav Shah on 12/08/25.
//

import Foundation

struct Patient: Identifiable {
    let id = UUID()
    var name: String
    var age: Int
    var gender: String
    var tags: [String]
    var notes: [Note]
    var labResults: [LabResult]
}
