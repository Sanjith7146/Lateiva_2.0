//
//  ActivitiesView.swift
//  Lateiva
//
//  Created by sanjithsethu on 28/11/21.
//

import SwiftUI

struct ActiviesInSetVC: View {
    
    @Binding var singleActivitySet: ActivitySets
    @Binding var setsa: [ActivitySets]
    
    // Local Buffer State
    @State private var localActivitySet: ActivitySets = ActivitySets(name: "", activities: [])
    
    @State private var isSheetEnabled6 = false
    @State private var selectedActivity: Activity? = nil
    
    // Helper to sync local changes back to the main binding
    private func syncChanges() {
        // Find the index of the current set in the main array and update it
        if let index = setsa.firstIndex(where: { $0.id == singleActivitySet.id }) {
            setsa[index] = localActivitySet
        }
    }
    
    var body: some View {
        List {
            ForEach(localActivitySet.activities) { activity in
                HStack {
                    VStack(alignment:.leading) {
                        Text(activity.name1)
                            .font(.headline)
                            .foregroundColor(Color(hue: 0.78, saturation: 1.0, brightness: 0.722))
                        
                        Text(activity.Priority)
                            .font(.subheadline)
                            .foregroundColor(Color(red: 0.42, green: 0.12, blue: 0.53))
                    }
                    
                    Spacer()
                    
                    Button {
                        selectedActivity = activity
                    } label: {
                        Text("Edit")
                            .foregroundColor(Color(red: 0.42, green: 0.12, blue: 0.53))
                    }
                    .buttonStyle(.bordered)
                    .tint(Color(red: 0.64, green: 0.61, blue: 0.96))
                }
                .padding()
                .background(Color(hue: 0.742, saturation: 0.149, brightness: 0.99)) // Purple Card
                .cornerRadius(20)
                .padding(.vertical, 1)
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
            }
            .onDelete { offsets in
                localActivitySet.activities.remove(atOffsets: offsets)

            }
            .onMove { source, destination in
                localActivitySet.activities.move(fromOffsets: source, toOffset: destination)
            }
        }
        .listStyle(PlainListStyle())
        .navigationTitle("Activities")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                EditButton()
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: { isSheetEnabled6 = true }) {
                    Image(systemName: "plus")
                }
            }
        }
        .onAppear {
            localActivitySet = singleActivitySet
        }
        .onDisappear {
            singleActivitySet = localActivitySet
            syncChanges()
        }
        .sheet(item: $selectedActivity) { activityToEdit in
            EditActivityVC(event: activityToEdit) { editAction in
                switch editAction {
                case .cancel:
                    break
                case .delete:
                    if let index = localActivitySet.activities.firstIndex(where: { $0.id == activityToEdit.id }) {
                        localActivitySet.activities.remove(at: index)
                    }
                case .save(let updatedActivity):
                    if let index = localActivitySet.activities.firstIndex(where: { $0.id == updatedActivity.id }) {
                        localActivitySet.activities[index] = updatedActivity
                    }
                }
                self.selectedActivity = nil
            }
        }
        .sheet(isPresented: $isSheetEnabled6) {
            NewActivityVC(activity: localActivitySet.activities) { newActivity in
                localActivitySet.activities.append(newActivity)
            }
        }
    }
}

struct ActiviesInSet_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            ActiviesInSetVC(
                singleActivitySet: .constant(ActivitySets(name: "Test", activities: [])),
                setsa: .constant([])
            )
        }
    }
}
