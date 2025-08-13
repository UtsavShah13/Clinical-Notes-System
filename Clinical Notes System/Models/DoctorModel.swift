//
//  NoteModel.swift
//  Clinical Notes System
//
//  Created by Utsav Shah on 12/08/25.
//

import Foundation

struct DoctorModel: Identifiable {
    let id = UUID()
    var name: String
    var specialization: String
    var patients: [Patient]
    var notesCount: Int { patients.reduce(0) { $0 + $1.notes.count } }
}
