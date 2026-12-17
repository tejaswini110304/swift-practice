//
//  Untitled.swift
//  TaskManager
//
//  Created by Venkata Yaswanth on 16/12/26.
//

import Foundation
import SwiftData
enum TaskPriority :String,CaseIterable,Identifiable{
    case low="Low"
    case medium="Medium"
    case high="High"
    var id:String {rawValue}
}
//In this we have intialise all the variables
@Model
//it tells that this class represnents data that needs to be stores and managed
final class TaskItem{
    var title:String
    var notes:String
    var createdAt:Date
    var dueDate:Date?
    var isCompleted:Bool
    var priorityRaw:String
    //it initialise the properties of a class when creating an object
    init(title:String,notes:String="",createdAt:Date = .now,dueDate:Date?=nil,
         isCompleted:Bool=false,
         priority: TaskPriority = .medium){
        self.title=title
        self.notes=notes
        self.createdAt=createdAt
        self.dueDate=dueDate
        self.isCompleted=isCompleted
        self.priorityRaw = priority.rawValue
    }
    var priority:TaskPriority{
        get{
            TaskPriority(rawValue: priorityRaw) ?? .medium
        }
        set{
            priorityRaw=newValue.rawValue
        }
    }
}

