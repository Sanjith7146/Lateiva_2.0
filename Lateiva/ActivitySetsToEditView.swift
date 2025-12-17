//
//  ActivitySetsToEditView.swift
//  Lateiva
//
//  Created by sanjithsethu on 28/11/21.
//

import SwiftUI

struct ActivitySetsForEditVC: View {
    
    @State var isSheetEnabled4 = false
    @Binding var setsa: [ActivitySets]
    
    var body: some View {
        List {
            ForEach($setsa) { $singleSetsa in
                NavigationLink(destination: ActiviesInSetVC(singleActivitySet: $singleSetsa, setsa: $setsa)) {
                    Text(singleSetsa.name)
                        .font(.headline)
                        .foregroundColor(Color(red: 0.42, green: 0.12, blue: 0.53))
                        .padding(.vertical, 8)
                }
                .padding()
                .background(Color(hue: 0.742, saturation: 0.149, brightness: 0.99))
                .cornerRadius(20)
                .padding(.vertical, 1)
                .listRowSeparator(.hidden)
                .listRowBackground(Color.clear)
            }
            .onDelete { offsets in
                setsa.remove(atOffsets: offsets)
            }
            .onMove { source, destination in
                setsa.move(fromOffsets: source, toOffset: destination)
            }
        }
        .listStyle(PlainListStyle())
        .navigationTitle("Activity Sets")
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                EditButton()
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: { isSheetEnabled4 = true }) {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $isSheetEnabled4){
            newActivitySetVC(ActiviteSet: $setsa)
        }
    }
}

struct ActivitySetsForEditVC_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            ActivitySetsForEditVC(setsa: .constant([ActivitySets(name: "Sample", activities: [])]))
        }
    }
}
