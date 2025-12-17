//
//  NewEventView.swift
//  Lateiva
//
//  Created by sanjithsethu on 28/11/21.
//

import SwiftUI

struct newEventVC: View {
    @Environment(\.presentationMode) var presentationMode
    
    @Binding var evente: [Event]
    @State var eventsss = Event(name: "",
                                Location: "",
                                date: Date.now)
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Information").foregroundColor(Color(red: 0.42, green: 0.12, blue: 0.53))) {
                    TextField("Name", text: $eventsss.name)
                    TextField("Location", text: $eventsss.Location)
                    
                    DatePicker(
                        "Date",
                        selection: $eventsss.date,
                        in: Date()...,
                        displayedComponents: [.date, .hourAndMinute]
                    )
                }
                
                Section {
                    VStack(spacing: 0) {
                        Button {
                            evente.append(eventsss)
                            presentationMode.wrappedValue.dismiss()
                        } label: {
                            Text("Save")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .foregroundColor(.blue)
                        }
                        .disabled(eventsss.name.isEmpty)
                        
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
            .navigationTitle("New Event")
        }
    }
}

struct newEventVC_Previews: PreviewProvider {
    static var previews: some View {
        newEventVC(evente: .constant([]))
    }
}
