//
//  ContentView.swift
//  TaskManager
//
//  Created by Venkata Yaswanth on 16/12/26.
//

//
//  TaskFilter.swift
//  TaskManager
//
//  Created by Venkata Yaswanth on 16/12/26.
//

import SwiftUI
import SwiftData
enum TaskFilter:String, CaseIterable,Identifiable{
    case all="All"
    case active="Active"
    case completed="Completed"
    var id:String{rawValue}
}
struct ContentView : View {
    @Environment(\.modelContext) private var modelContext//it is used to insert and delete tasks
    @Query(sort: \TaskItem.createdAt ,order: .reverse)//fetches task from the swiftData
    private var tasks: [TaskItem]
    //it is used to store the values whatever we changes
    @State private var searchText=""//if user wants to search something it can be stores
    @State private var selectedFilter: TaskFilter = .all//it is used to store the filter data
    @State private var showingAddTask=false//it control screen opne or not
    //it filter the tasks
    private var visibleTasks: [TaskItem]{
        tasks.filter{
            task in
            let matchesSearch=searchText.isEmpty ||//it will check that text is empty or whether it is present in title or notes
            task.title.localizedCaseInsensitiveContains(searchText) ||
            task.notes.localizedCaseInsensitiveContains(searchText)
            let matchesFilter:Bool
            switch selectedFilter {
            case .all:
                matchesFilter=true
            case .active:matchesFilter =
                !task.isCompleted
            case .completed:matchesFilter=task.isCompleted
            }
            return matchesSearch && matchesFilter
        }
    }
    //it displays the main screen
    var body: some View{
        NavigationStack{
            //it will navigate from one  screen to anothe
            VStack{
                Picker("Filter",selection: $selectedFilter){
                    ForEach(TaskFilter.allCases){
                        filter in Text(filter.rawValue).tag(filter)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                if visibleTasks.isEmpty{
                    ContentUnavailableView(
                        "No Tasks",
                        systemImage: "checklist",
                        description: Text("Add a task or change your filters."))
                }
                else{
                    List{
                        ForEach(visibleTasks){
                            
                            task in NavigationLink{
                                TaskDetailView(task: task)
                            }
                            label: {
                                TaskRowView(task:task)
                            }
                        }
                        .onDelete(perform: deleteTasks)
                    }
                    .listStyle(.insetGrouped)
                }
            }
            .navigationTitle("My Tasks")
            .searchable(text:$searchText,
            prompt: "search title or notes")
            .toolbar{
                ToolbarItem(placement: .topBarTrailing){
                    Button{
                        showingAddTask=true
                    }
                    label:{
                        Label("Add Task",systemImage: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddTask){
                AddTaskView()
            }
        }
    }
    private func deleteTasks(at offsets:IndexSet){
        for index in offsets{
            modelContext.delete(visibleTasks[index])
        }
    }
}

