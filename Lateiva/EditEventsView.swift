//
//  editEvents.swift
//  Lateiva
//
//  Created by sanjithsethu on 28/11/21.
//

import SwiftUI

enum EditAction {
    case cancel
    case delete
    case save (Event)
}

struct editEventsVC: View {
    
    init(event: Event, dismiss: @escaping (EditAction) -> Void) {
        self.dismiss = dismiss
        self._event = State(initialValue: event)
    }
    
    @Environment(\.presentationMode) var presentationMode
    @State var event: Event
    var dismiss : (EditAction) -> Void
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Information").foregroundColor(Color(red: 0.42, green: 0.12, blue: 0.53))) {
                    TextField("Name", text: $event.name)
                    TextField("Location", text: $event.Location)
                    
                    DatePicker(
                        "Date",
                        selection: $event.date,
                        in: Date()...,
                        displayedComponents: [.date, .hourAndMinute]
                    )
                }
                
                Section {
                    VStack(spacing: 0) {
                        Button {
                            dismiss(.save(event))
                            presentationMode.wrappedValue.dismiss()
                        } label: {
                            Text("Save")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .foregroundColor(.blue)
                        }
                        .disabled(event.name.isEmpty)
                        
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
                        Text("Delete Event")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red)
                            .foregroundColor(.white)
                    }
                    .listRowInsets(EdgeInsets())
                }
            }
            .navigationTitle("Edit Event")
        }
    }
}

struct editEvents_Previews: PreviewProvider {
    static var previews: some View {
        editEventsVC(event: Event(name: "School", Location: "SST", date: Date.now)) { _ in
            
        }.preferredColorScheme(.light)
    }
}
