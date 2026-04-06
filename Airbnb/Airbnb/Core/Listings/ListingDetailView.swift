//
//  ListingDetailView.swift
//  Airbnb
//
//  Created by Shivam on 06/04/26.
//

import SwiftUI

struct ListingDetailView: View {
    var body: some View {
        ScrollView{
            LisitingImageCarousalView()
                .frame(height: 320)
            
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
                
        }
        .ignoresSafeArea()
    }
}

#Preview {
    ListingDetailView()
}
