//
//  NoteModel.swift
//  Clinical Notes System
//
//  Created by Utsav Shah on 12/08/25.
//

import Foundation

struct Note: Identifiable {
    let id = UUID()
    var chiefComplaints: String
    var diagnosis: String
    var medications: String
    var followUpPlan: String
    var createdAt: Date = Date()
}
