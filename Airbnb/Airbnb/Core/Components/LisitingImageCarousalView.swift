//
//  LisitingImageCarousalView.swift
//  Airbnb
//
//  Created by Shivam on 06/04/26.
//

import SwiftUI

struct LisitingImageCarousalView: View {
    let images = [
        "listing-1",
        "listing-2",
        "listing-3",
        "listing-4"
    ]
    var body: some View {
        TabView{
            ForEach(images,id: \.self){image in
                   Image(image)
                    .resizable()
                    .scaledToFill()
            }
        }
        .tabViewStyle(.page)
    }
}

#Preview {
    LisitingImageCarousalView()
}
