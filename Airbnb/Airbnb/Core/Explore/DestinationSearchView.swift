//
//  DestinationSearchView.swift
//  Airbnb
//
//  Created by Shivam on 07/04/26.
//

import SwiftUI

enum DestinationSearchoptions {
    case location
    case dates
    case guests
}

struct DestinationSearchView: View {
    @State private var destination: String = ""
    @State private var selectedOption : DestinationSearchoptions = .location
    @State private var startDate = Date()
    @State private var endDate = Date()
    @State private var numGuest = 0
    @Binding var dismiss: Bool
    var body: some View {
        VStack{
            HStack{
                Button{
                    withAnimation(.snappy){
                        dismiss.toggle()
                    }
                }label: {
                    Image(systemName: "xmark.circle")
                        .imageScale(.large)
                        .foregroundStyle(.black)
                }
                
                Spacer()
                
                if !destination.isEmpty {
                    Button("Clear"){
                        
                    }
                    .foregroundStyle(.black)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                }
            }
            .padding()
           
            VStack(alignment:.leading){
                if selectedOption == .location{
                    Text("Where to?")
                        .font(.title)
                        .fontWeight(.semibold)
                    HStack{
                        Image(systemName: "magnifyingglass")
                            .imageScale(.small)
                        TextField("Search Destination",text: $destination)
                            .font(.subheadline)
                    }
                    .frame(height: 44)
                    .padding(.horizontal)
                    .overlay {
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(lineWidth: 1.0)
                            .foregroundStyle(Color(.systemGray4))
                    }
                }else{
                    CollapsedPickerView(title: "Where", description: "Add destination")
                }
            }
            .modifier(CollapsibleDestinationViewModifier())
            .frame(height: selectedOption == .location ? 120 : 64)
            .onTapGesture {
                withAnimation(.snappy) {selectedOption = .location}
            }
            
            //date selection view
            VStack(alignment:.leading){
                if selectedOption == .dates {
                    Text("Whens you trip?")
                        .font(.title2)
                        .fontWeight(.semibold)
                    VStack{
                        DatePicker("From", selection: $startDate,displayedComponents: .date)
                        
                        Divider()
                        
                        DatePicker("To", selection: $endDate,displayedComponents: .date)
                    }
                    .foregroundStyle(.gray)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                    
                }else{
                    CollapsedPickerView(title: "When", description: "Add dates")
                }
            }
            .modifier(CollapsibleDestinationViewModifier())
            .frame(height: selectedOption == .dates ? 180 : 64)
            .onTapGesture {
                withAnimation(.snappy) {selectedOption = .dates}
            }
            
            VStack(alignment: .leading){
                if selectedOption == .guests {
                    Text("Who's Comeing")
                    
                    Stepper{
                        Text("\(numGuest) Guests")
                    } onIncrement: {
                       numGuest += 1
                    } onDecrement: {
                        guard numGuest > 0 else {return}
                        numGuest -= 1
                    }
                    
                }else{
                    CollapsedPickerView(title: "When", description: "Add dates")
                }
            }
            .modifier(CollapsibleDestinationViewModifier())
            .frame(height: selectedOption == .guests ? 120 : 64)
            .onTapGesture {
                withAnimation(.snappy) {selectedOption = .guests}
            }
        }
        Spacer()
    }
}


struct CollapsibleDestinationViewModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding()
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .padding()
            .shadow(radius: 10)
    }
}


struct CollapsedPickerView : View {
    var title: String
    var description: String
    var body: some View {
        VStack{
            HStack{
                Text(title)
                    .foregroundStyle(.gray)
                Spacer()
                Text(description)
            }
            .fontWeight(.semibold)
            .font(.subheadline)
        }
//        .padding()
//        .background(.white)
//        .clipShape(RoundedRectangle(cornerRadius: 12))
//        .padding()
//        .shadow(radius: 10)
    }
}

#Preview {
    DestinationSearchView(dismiss: .constant(false))
}
