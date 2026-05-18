//
//  RowView.swift
//  Predators
//
//  Created by MOKSHA on 21/02/26.
//

import SwiftUI

struct RowView:View {
  
    let predatorImage: String
    let name: String
    let predatorType: PredatorsType
    
    var body: some View {
        HStack {
            Image(predatorImage)
                .resizable()
                .scaledToFit()
                .frame(width: 95,height: 95)
                .shadow(color: .white, radius: 1)
            VStack(alignment: .leading) {
                Text(name)
                    .fontWeight(.bold)
               
                Text(predatorType.rawValue)
                    .fontWeight(.semibold)
                    .padding(.horizontal,13)
                    .padding(.vertical, 5)
                    .background(predatorType.BackGroundColor)
                    .clipShape(.capsule)
            }
            .padding(.leading, 5)
        }
    }
}

#Preview {
    RowView(predatorImage: "compsognathus", name: "Compsognathus", predatorType: .land)
}
