//
//  EditActivityView.swift
//  Lateiva
//
//  Created by sanjithsethu on 28/11/21.
//

import SwiftUI

enum EditAction1 {
    case cancel
    case delete
    case save (Activity)
}

struct EditActivityVC: View {
    
    init(event: Activity, dismiss: @escaping (EditAction1) -> Void) {
        self.dismiss = dismiss
        self._EditActivities = State(initialValue: event)
    }
    
    @State var EditActivities: Activity
    @Environment(\.presentationMode) var presentationMode
    
    var dismiss : (EditAction1) -> Void
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Name").foregroundColor(Color(red: 0.42, green: 0.12, blue: 0.53))) {
                    TextField("Name", text: $EditActivities.name1)
                }
                
                Section(header: Text("Time").foregroundColor(Color(red: 0.42, green: 0.12, blue: 0.53))) {
                    Stepper("Min time: \(EditActivities.minTime)", value: $EditActivities.minTime, in: 0...EditActivities.maxTime)
                    Stepper("Max time: \(EditActivities.maxTime)", value: $EditActivities.maxTime, in: EditActivities.minTime...1000)
                }
                
                Section(header: Text("Priority").foregroundColor(Color(red: 0.42, green: 0.12, blue: 0.53))) {
                    Picker("Priority", selection: $EditActivities.Priority) {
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
                            dismiss(.save(EditActivities))
                            presentationMode.wrappedValue.dismiss()
                        } label: {
                            Text("Save")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .foregroundColor(.blue)
                        }
                        
                        Rectangle()
                            .fill(Color(UIColor.separator))
                            .frame(height: 0.5)
                            .padding(.horizontal, 20)
                        
                        Button {
                            dismiss(.cancel)
                            presentationMode.wrappedValue.dismiss()
                        } label: {
                            Text("Discard Changes")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .foregroundColor(.red)
                        }
                    }
                    .listRowInsets(EdgeInsets())
                }
                
                Section {
                     Button {
                         dismiss(.delete)
                         presentationMode.wrappedValue.dismiss()
                     } label: {
                          Text("Delete Activity")
                              .fontWeight(.semibold)
                              .frame(maxWidth: .infinity)
                              .padding()
                              .background(Color.red)
                              .foregroundColor(.white)
                     }
                     .listRowInsets(EdgeInsets())
                }
            }
            .navigationTitle("Edit Activity")
        }
    }
}

struct EditActivityVC_Previews: PreviewProvider {
    static var previews: some View {
        EditActivityVC(event:Activity(name1: "Brushing", timeSpending: 15, Percentage: "20%", Priority: "High Priority", minTime: 1, maxTime: 5)) { _ in
        }.preferredColorScheme(.light)
    }
}
