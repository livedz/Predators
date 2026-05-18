//
//  PredatorDetails.swift
//  Predators
//
//  Created by MOKSHA on 22/02/26.
//

import SwiftUI
import MapKit

struct PredatorDetails: View {
    let predator: AppexPredators
    @State var cameraPosition: MapCameraPosition
    @Namespace var nameSpace
    @State private var isShowing = false
    
    var body: some View {
        GeometryReader { geo in 
            ScrollView {
                ZStack {
                    Image(predator.type.rawValue)
                        .resizable()
                        .scaledToFit()
                        .overlay {
                            LinearGradient(stops: [
                                Gradient.Stop(color: .clear, location: 0.8),
                                Gradient.Stop(color: .black, location: 1)
                            ], startPoint: .top, endPoint: .bottom)
                        }
                    
                    Image(predator.predatorImage)
                        .resizable()
                        .scaledToFit()
                        .frame(width: geo.size.width/1.5, height: geo.size.height/3.7)
                        .scaleEffect(x: -1)
                        .shadow(color: .black, radius: 8)
                        .offset(x: 55, y: 50)
                        .onTapGesture {
                            isShowing.toggle()
                        }
                        .popover(isPresented: $isShowing) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Appears in: ")
                                    .font(.title3)
                                    .padding(.top,5)
                                ForEach(predator.movies, id: \.self) { movie in
                                    Text("• " + movie)
                                        .font(.subheadline)
                                }
                            }
                            .padding()
                            .presentationCompactAdaptation(.popover)
                        }
                }
                VStack(alignment: .leading) {
                       
                    Text(predator.name)
                        .font(.largeTitle)
                    NavigationLink {
                        PredatorMap(cameraPosition:  .camera(MapCamera(centerCoordinate: predator.location, distance: 30000,heading: 250,pitch: 80)))
                            .navigationTransition(.zoom(sourceID: 1, in: nameSpace))
                    }
                    label: {
                        Map(position: $cameraPosition){
                            Annotation("", coordinate: predator.location) {
                                Image(systemName: "mappin.and.ellipse")
                                    .font(.largeTitle)
                                    .imageScale(.large)
                                    .symbolEffect(.pulse)
                            }
                        }
                        .frame(height: 135)
                        .overlay(alignment: .topLeading) {
                            Text("Current Location")
                                .font(.title3)
                                .padding([.leading,.bottom],6)
                                .padding(.trailing,8)
                                .background(.black.opacity(0.33))
                                .clipShape(.rect(bottomTrailingRadius: 15))
                        }
                        .overlay(alignment: .trailing) {
                            Image(systemName: "greaterthan")
                                .font(.title3)
                                .imageScale(.large)
                                .padding(.trailing, 8)
                        }
                    }
                    .clipShape(.rect(cornerRadius: 15))
                    .matchedTransitionSource(id: 1, in: nameSpace)
                 
                    Text("Movie Moments")
                        .font(.title)
                        .padding(.top, 15)
                    
                    ForEach(predator.movieScenes) { scene in
                        Text(scene.movie)
                            .font(.title2)
                            .padding(.vertical,1)
                        
                        Text(scene.sceneDescription)
                            .padding(.bottom,15)
                    }
                    
                    if let link = URL(string: predator.link) {
                        Text("Read more:")
                            .font(.caption)
                        
                        Link(predator.link, destination: link)
                    }
                    
                }
                .padding(15)
                .frame(width: geo.size.width, alignment: .leading)
              
            }
        }
        .ignoresSafeArea()
    }
}

#Preview {
    let predator = PredatorsData().appexPredators[2]
    NavigationStack {
        PredatorDetails(predator: predator, cameraPosition: .camera(MapCamera(centerCoordinate: predator.location, distance: 30000)))
    }
}
