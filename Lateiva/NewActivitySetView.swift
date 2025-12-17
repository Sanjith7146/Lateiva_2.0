//
//  NewActivitySetView.swift
//  Lateiva
//
//  Created by sanjithsethu on 28/11/21.
//

import SwiftUI

struct newActivitySetVC: View {
    @Environment(\.presentationMode) var presentationMode
    @Binding var ActiviteSet: [ActivitySets]
    @State var ActivtysetNew = ActivitySets( name: "", activities: [])
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Information").foregroundColor(Color(red: 0.42, green: 0.12, blue: 0.53))) {
                    TextField("Name", text: $ActivtysetNew.name)
                }
                
                Section {
                    VStack(spacing: 0) {
                        Button {
                            ActiviteSet.append(ActivtysetNew)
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
            .navigationTitle("New Activity Set")
        }
    }
}

struct newActivitySet_Previews: PreviewProvider {
    static var previews: some View {
        newActivitySetVC(ActiviteSet: .constant([])).preferredColorScheme(.light)
    }
}
