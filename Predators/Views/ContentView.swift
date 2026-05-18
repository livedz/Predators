//
//  ContentView.swift
//  Predators
//
//  Created by MOKSHA on 16/02/26.
//

import SwiftUI
import MapKit

struct ContentView: View {
    
    @State var predators = PredatorsData()
    @State var searchText = ""
    @State var alphabatical = false
    @State var selectedType: PredatorsType = .all
    @State var selectedMovie: MovieName = .all
    
    var filteredPredators: [AppexPredators] {
        predators.filtered(by: selectedType, movie: selectedMovie, searchText: searchText, alphabetical: alphabatical)
    }
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(filteredPredators) { predator in
                    NavigationLink {
                        PredatorDetails(predator: predator,
                                    cameraPosition: .camera(MapCamera(centerCoordinate: predator.location, distance: 30000)))
                    } label: {
                        RowView(predatorImage: predator.predatorImage, name: predator.name, predatorType: predator.type)
                    }
                }
                .onDelete(perform: deleteRow)
            }
            .navigationTitle("Apex Predators")
            .searchable(text: $searchText,placement: .navigationBarDrawer(displayMode: .always))
            .autocorrectionDisabled()
            .animation(.default, value: searchText)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        withAnimation {
                            alphabatical.toggle()
                        }
                    } label: {
                        Image(systemName: alphabatical ? "textformat" : "film" )
                            .symbolEffect(.bounce, value: alphabatical)
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Menu {
                        if alphabatical {
                            Picker("Filter", selection: $selectedType) {
                                ForEach(PredatorsType.allCases) { type in
                                    Label(type.rawValue, systemImage: type.icon)
                                    
                                }
                            }
                        } else {
                            Picker("Filter", selection: $selectedMovie) {
                                ForEach(MovieName.allCases) { movie in
                                    Label(movie.name, systemImage : "film")
                                }
                            }
                        }
                    } label: {
                        Image(systemName: "slider.horizontal.3")
                    }
                }
            }
        }
    }
    
    func deleteRow(at offsets: IndexSet) {
        // 1. Get the IDs from the current VISIBLE (filtered) list
        let idsToDelete = offsets.map {
            filteredPredators[$0].id
        }
        // 2. Delete from the actual SOURCE list
        withAnimation {
            predators.allAppexPredators.removeAll { item in
                idsToDelete.contains(item.id)
            }
        }
    }
}

private extension Array {
    subscript(safe index: Index) -> Element? {
        indices.contains(index) ? self[index] : nil
    }
}

#Preview {
    ContentView()
}

