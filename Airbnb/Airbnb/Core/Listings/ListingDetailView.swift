//
//  ListingDetailView.swift
//  Airbnb
//
//  Created by Shivam on 06/04/26.
//

import SwiftUI
import MapKit
struct ListingDetailView: View {
    @Environment(\.dismiss) private var dismiss
    var body: some View {
        ScrollView{
            ZStack(alignment: .topLeading) {
                LisitingImageCarousalView()
                    .frame(height: 320)
                
                Button{
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .foregroundStyle(.black)
                        .padding(12)
                        .background{
                            Circle()
                                .fill(.white)
                                .frame(width: 32,height: 32)
                        }
                        .padding(32)
                }
                
            }
            
            VStack(alignment: .leading,spacing: 8) {
                Text("Miami Villa")
                    .font(.title)
                    .fontWeight(.semibold)
                
                VStack(alignment:.leading){
                    HStack(spacing: 2){
                        Image(systemName: "star.fill")
                        Text("4.86")
                        Text(" - ")
                        Text("28 reveiews")
                            .underline()
                            .fontWeight(.semibold)
                    }
                    .foregroundStyle(.black)
                    Text("Miami, Florida")
                }
            }
            .padding(.leading)
            .frame(maxWidth: .infinity ,alignment: .leading)
            
            Divider()
            
            //Host info View
            HStack{
                VStack(alignment:.leading,spacing: 4){
                    Text("Entire Villa Hosted by John Smith")
                        .font(.headline)
                        .frame(width: 250,alignment: .leading)
                    HStack{
                        Text("4 guests -")
                        Text("4 bedrooms -")
                        Text("4 beds -")
                        Text("3 baths")
                    }
                    .font(.caption)
                }
                .frame(width: 300,alignment: .leading)
                Spacer()
                
                //profile image view
                Image("male-profile-photo")
                    .resizable()
                    .frame(width: 64, height: 64)
                    .scaledToFill()
                    .clipShape(Circle())
            }
            .padding()
            
            Divider()
            
            // listing Feature
            VStack(alignment: .leading, spacing: 16){
                ForEach(0..<2){feature in
                    HStack(spacing:12){
                        Image(systemName: "medal")
                        VStack(alignment: .leading,spacing: 4){
                            Text("Superhost")
                                .font(.footnote)
                                .fontWeight(.semibold)
                            
                            Text("Superhost are experenced, highly-rated hosts who are verified to book directly with you.")
                                .font(.caption)
                                .foregroundStyle(.gray)
                        }
                        
                        Spacer()
                    }
                }
            }
            .padding()
                
            Divider()
            
            VStack(alignment:.leading,spacing: 16){
                Text("Where you'll sleep")
                    .font(.headline)
                ScrollView(.horizontal,showsIndicators: false) {
                    HStack(spacing: 16){
                        ForEach(1..<5){bedroom in
                            VStack{
                                Image(systemName: "bed.double")
                                
                                Text("Bedroom \(bedroom)")
                            }
                            .frame(width: 132, height: 100)
                            .overlay {
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(lineWidth: 1)
                                    .foregroundStyle(.gray)
                            }
                        }
                    }
                }
                .scrollTargetBehavior(.paging)
            }
            .padding()
            
            Divider()
            
            VStack(alignment:.leading,spacing: 16){
                Text("What this place offers")
                    .font(.headline)
                
                ForEach(0..<5){feature in
                    HStack{
                        Image(systemName: "wifi")
                            .frame(width:32)
                        
                        Text("Wifi")
                            .font(.footnote)
                        Spacer()
                    }
                }
            }
            .padding()
            
            Divider()
            
            VStack(alignment: .leading,spacing: 16) {
                Text("Where you'll be")
                    .font(.headline)
                
                Map()
                    .frame(height: 200)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .padding()
            
            
        }
        .ignoresSafeArea()
        .padding(.bottom,64)
        .overlay(alignment:.bottom){
            VStack {
                Divider()
                    .padding(.bottom)
                
                HStack{
                    VStack(alignment:.leading){
                        Text("$500")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                        Text("Total before taxes")
                            .font(.footnote)
                        Text("Oct 15 - 20")
                            .font(.footnote)
                            .fontWeight(.semibold)
                            .underline()
                        
                    }
                    Spacer()
                    
                    Button{
                        
                    } label: {
                        Text("Reserve")
                            .foregroundStyle(.white)
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .frame(width: 140, height: 40)
                            .background(.pink)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                }
            }
            .padding(.horizontal,32)
            .background(.white)
        }
    }
}

#Preview {
    ListingDetailView()
}
