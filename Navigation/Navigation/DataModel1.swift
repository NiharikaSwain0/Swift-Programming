//
//  DataModel1.swift
//  Navigation
//
//  Created by Niharika Swain on 07/12/26.
//

import Foundation
import SwiftUI

struct Course{
    var courseID : Int = 0
    var courseTitle : String = ""
    var courseSemester : Int = 3
    var courseCredits : Int = 4
    var courseColor: Color = .clear
    
    static var courses = [Course(courseID: 1, courseTitle: "Maths", courseColor: .red),
                          Course(courseID: 2, courseTitle: "Science", courseColor: .yellow),
                          Course(courseID: 3, courseTitle: "English", courseColor: .green),
                          Course(courseID: 4, courseTitle: "Sanskrit", courseColor: .blue)]
}

struct Assignment{
    var assignmentID: Int = 0
    var assignmentTitle: String = ""
    var assignmentMaxMarks = 100
    var assignmentQuestions = ["What","When","How"]
    var assignmentColor : Color = .clear
    
    static var assignments = [
        Assignment(assignmentID: 1, assignmentTitle: "Swift Literals", assignmentColor: .brown),
        Assignment(assignmentID: 2, assignmentTitle: "Dynamic Programming", assignmentColor: .purple),
        Assignment(assignmentID: 3, assignmentTitle: "Phonetics", assignmentColor: .green)
    ]
}

struct Reminder{
    var reminderID: Int = 0
    var reminderTitle :String
    var reminderDescription :String = "I need to reminded to drink water"
    var reminderColor: Color = .clear
    
    static var reminders = [
        Reminder(reminderID: 1, reminderTitle: "Water Intake",reminderColor: .blue),
        Reminder(reminderID: 2, reminderTitle: "Eat Protein",reminderColor: .gray),
        Reminder(reminderID: 3, reminderTitle: "Exercise",reminderColor: .cyan)
    ]
}
