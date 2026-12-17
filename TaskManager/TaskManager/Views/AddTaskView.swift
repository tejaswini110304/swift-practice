//
//  AddTaskView.swift
//  TaskManager
//
//  Created by Venkata Yaswanth on 16/12/26.
//

import SwiftUI
import SwiftData
//it is  a structure and it creates a new task
struct AddTaskView:View{
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var title=""
    @State private var notes=""
    @State private var priority: TaskPriority = .medium
    @State private var includeDueDate=false
    @State private var dueDate=Date.now
    @State private var errorMessage:String?
    
    var body: some View{
        NavigationStack{
            Form{
                Section("Task") {
                    TextField("Title", text: $title)
                    TextField("Notes", text: $notes, axis: .vertical)
                        .lineLimit(3...6)
                }
                Section("Details"){
                    Picker("Priority", selection: $priority){
                        ForEach(TaskPriority.allCases){
                            item in Text(item.rawValue).tag(item)
                        }
                    }
                    Toggle("set due date", isOn:$includeDueDate)
                    if includeDueDate{
                        DatePicker("Due date",selection:$dueDate,displayedComponents: .date)
                    }
                }
                if let errorMessage{
                    Section{
                        Text(errorMessage).foregroundStyle(.red)
                    }
                }
            }
            .navigationTitle("new Task")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(placement: .cancellationAction){
                    Button("cancel"){
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction){
                    Button("save"){
                        saveTask()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines) .isEmpty)
                }
            }
        }
    }
    private func saveTask(){
        let cleanTitle=title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanTitle.isEmpty else{
            errorMessage="please enter a task title."
            return
        }
        let task=TaskItem(
            title:cleanTitle,
            notes:notes,
            dueDate: includeDueDate ? dueDate : nil,
            priority: priority
            )
        modelContext.insert(task)
        dismiss()
    }
}
