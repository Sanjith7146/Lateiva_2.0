//
//  NewActivityView.swift
//  Lateiva
//
//  Created by sanjithsethu on 28/11/21.
//

import SwiftUI

struct NewActivityVC: View {
    
    init(activity: [Activity], onSave: @escaping (Activity) -> Void) {
        self.onSave = onSave
        self.activityList = activity
    }
    
    @Environment(\.presentationMode) var presentationMode
    var onSave: (Activity) -> Void
    var activityList: [Activity]
    
    @State var newActivity = Activity(name1: "",
                                      timeSpending: 15,
                                      Percentage: "20%",
                                      Priority: "Medium Priority",
                                      minTime: 10,
                                      maxTime: 60)
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Name").foregroundColor(Color(red: 0.42, green: 0.12, blue: 0.53))) {
                    TextField("Name", text: $newActivity.name1)
                }
                
                Section(header: Text("Time").foregroundColor(Color(red: 0.42, green: 0.12, blue: 0.53))) {
                    Stepper("Min time: \(newActivity.minTime)", value: $newActivity.minTime, in: 0...newActivity.maxTime)
                    Stepper("Max time: \(newActivity.maxTime)", value: $newActivity.maxTime, in: newActivity.minTime...1000)
                }
                
                Section(header: Text("Priority").foregroundColor(Color(red: 0.42, green: 0.12, blue: 0.53))) {
                    Picker("Priority", selection: $newActivity.Priority) {
                        Text("Very High Priority").tag("Very High Priority")
                        Text("High Priority").tag("High Priority")
                        Text("Medium Priority").tag("Medium Priority")
                        Text("Low Priority").tag("Low Priority")
                        Text("Very Low Priority").tag("Very Low Priority")
                    }
                }
                
                Section {
                    VStack(spacing: 0) {
                        Button {
                            onSave(newActivity)
                            presentationMode.wrappedValue.dismiss()
                        } label: {
                            Text("Save")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .foregroundColor(.blue)
                        }
                        .disabled(newActivity.name1.isEmpty)
                        
                        Rectangle()
                            .fill(Color(UIColor.separator))
                            .frame(height: 0.5)
                            .padding(.horizontal, 20)
                        
                        Button {
                            presentationMode.wrappedValue.dismiss()
                        } label: {
                            Text("Cancel")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .foregroundColor(.red)
                        }
                    }
                    .listRowInsets(EdgeInsets())
                }
            }
            .navigationTitle("New Activity")
        }
    }
}

struct NewActivityVC_Previews: PreviewProvider {
    static var previews: some View {
        NewActivityVC(activity: []) { _ in
        }
    }
}
