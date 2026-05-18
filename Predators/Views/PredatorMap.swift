//
//  PredatorMap.swift
//  Predators
//
//  Created by MOKSHA on 22/02/26.
//

import SwiftUI
import MapKit

struct PredatorMap: View {
    
    let predator = PredatorsData()
    @State var cameraPosition: MapCameraPosition
    @State var satellite = false
    
    var body: some View {
        Map(position: $cameraPosition) {
            ForEach(predator.appexPredators) { predator in
                Annotation(predator.name, coordinate: predator.location) {
                      Image(predator.predatorImage)
                        .resizable()
                        .scaledToFit()
                        .frame(height: 100)
                        .scaleEffect(x: -1)
                        .shadow(color: .white, radius: 8)
                }
            }
            
        }
        .mapStyle(satellite ? .imagery(elevation: .realistic) : .standard(elevation: .realistic))
        .overlay(alignment: .bottomTrailing) {
            Button {
                satellite.toggle()
            } label: {
                Image(systemName: satellite ? "globe.americas.fill" : "globe.americas")
                    .font(.largeTitle)
                    .imageScale(.large)
                    .background(.ultraThinMaterial)
                    .clipShape(.circle)
                    .shadow(radius: 3)
                    .padding()
            }
        }
    }
}

#Preview {
    PredatorMap(cameraPosition: .camera(MapCamera(centerCoordinate: PredatorsData().appexPredators[2].location, distance: 30000,heading: 250,pitch: 80)))
}

