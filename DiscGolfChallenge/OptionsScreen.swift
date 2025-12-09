//
//  OptionsScreen.swift
//  DiscGolfChallenge
//
//  Created by McKenzie, Cameron - Student on 10/24/25.
//
import SwiftUI
import MapKit

struct Hole: Identifiable {
    let id: Int
    let name: String
    let tee: CLLocationCoordinate2D
    let basket: CLLocationCoordinate2D
}

let holes: [Hole] = [
    Hole(id: 1, name: "Hole 1", tee: CLLocationCoordinate2D(latitude: 40.5564509, longitude: -105.1390831),
         basket: CLLocationCoordinate2D(latitude: 40.5565559, longitude: -105.1379600)),
    Hole(id: 2, name: "Hole 2", tee: CLLocationCoordinate2D(latitude: 40.5566772, longitude: -105.1375496),
         basket: CLLocationCoordinate2D(latitude: 40.5569357, longitude: -105.1367495)),
    Hole(id: 3, name: "Hole 3", tee: CLLocationCoordinate2D(latitude: 40.5571974, longitude: -105.1357486),
         basket: CLLocationCoordinate2D(latitude: 40.5570549, longitude: -105.1347512)),
    Hole(id: 4, name: "Hole 4", tee: CLLocationCoordinate2D(latitude: 40.55753, longitude: -105.13584),
         basket: CLLocationCoordinate2D(latitude: 40.55746, longitude: -105.13697)),
    Hole(id: 5, name: "Hole 5", tee: CLLocationCoordinate2D(latitude: 40.55776, longitude: -105.13708),
         basket: CLLocationCoordinate2D(latitude: 40.55788, longitude: -105.13545)),
    Hole(id: 6, name: "Hole 6", tee: CLLocationCoordinate2D(latitude: 40.55770, longitude: -105.13526),
         basket: CLLocationCoordinate2D(latitude: 40.55753, longitude: -105.13420)),
    Hole(id: 7, name: "Hole 7", tee: CLLocationCoordinate2D(latitude: 40.55781, longitude: -105.13455),
         basket: CLLocationCoordinate2D(latitude: 40.55838, longitude: -105.13588)),
    Hole(id: 8, name: "Hole 8", tee: CLLocationCoordinate2D(latitude: 40.55834, longitude: -105.13627),
         basket: CLLocationCoordinate2D(latitude: 40.55845, longitude: -105.13754)),
    Hole(id: 9, name: "Hole 9", tee: CLLocationCoordinate2D(latitude: 40.55882, longitude: -105.13707),
         basket: CLLocationCoordinate2D(latitude: 40.55858, longitude: -105.13565)),
    Hole(id: 10, name: "Hole 10", tee: CLLocationCoordinate2D(latitude: 40.558376, longitude: -105.135466),
         basket: CLLocationCoordinate2D(latitude: 40.558763, longitude: -105.134242)),
    Hole(id: 11, name: "Hole 11", tee: CLLocationCoordinate2D(latitude: 40.558885, longitude: -105.134107),
         basket: CLLocationCoordinate2D(latitude: 40.559135, longitude: -105.134385)),
    Hole(id: 12, name: "Hole 12", tee: CLLocationCoordinate2D(latitude: 40.559379, longitude: -105.134151),
         basket: CLLocationCoordinate2D(latitude: 40.559030, longitude: -105.135471)),
    Hole(id: 13, name: "Hole 13", tee: CLLocationCoordinate2D(latitude: 40.558914, longitude: -105.135949),
         basket: CLLocationCoordinate2D(latitude: 40.559783, longitude: -105.135804)),
    Hole(id: 14, name: "Hole 14", tee: CLLocationCoordinate2D(latitude: 40.559697, longitude: -105.135522),
         basket: CLLocationCoordinate2D(latitude: 40.560467, longitude: -105.134485)),
    Hole(id: 15, name: "Hole 15", tee: CLLocationCoordinate2D(latitude: 40.560616, longitude: -105.134974),
         basket: CLLocationCoordinate2D(latitude: 40.560337, longitude: -105.136424)),
    Hole(id: 16, name: "Hole 16", tee: CLLocationCoordinate2D(latitude: 40.560543, longitude: -105.136820),
         basket: CLLocationCoordinate2D(latitude: 40.559436, longitude: -105.137056)),
    Hole(id: 17, name: "Hole 17", tee: CLLocationCoordinate2D(latitude: 40.558889, longitude: -105.137061),
         basket: CLLocationCoordinate2D(latitude: 40.558592, longitude: -105.139183)),
    Hole(id: 18, name: "Hole 18", tee: CLLocationCoordinate2D(latitude: 40.558345, longitude: -105.139454),
         basket: CLLocationCoordinate2D(latitude: 40.557291, longitude: -105.139472))
]

struct OptionsScreen: View {
    @State private var playInOrder = true
    @State private var selectedHoles: Set<Int> = []
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {
                Text("Choose Your Play Style")
                    .font(.title3.bold())
                    .padding(.top)
                
                Picker("Play Mode", selection: $playInOrder) {
                    Text("In Order (1–18)").tag(true)
                    Text("Pick Holes Manually").tag(false)
                }
                .pickerStyle(.segmented)
                .padding(.horizontal)
                
                if !playInOrder {
                    ScrollView {
                        VStack(alignment: .leading, spacing: 8) {
                            ForEach(holes) { hole in
                                Button(action: {
                                    if selectedHoles.contains(hole.id) {
                                        selectedHoles.remove(hole.id)
                                    } else {
                                        selectedHoles.insert(hole.id)
                                    }
                                }) {
                                    HStack {
                                        Text(hole.name)
                                            .font(.system(size: 18))
                                            .foregroundColor(.black)
                                        Spacer()
                                        Image(systemName: selectedHoles.contains(hole.id) ? "checkmark.circle.fill" : "circle")
                                            .foregroundColor(selectedHoles.contains(hole.id) ? .green : .gray)
                                    }
                                    .padding(.vertical, 6)
                                }
                                Divider()
                            }
                        }
                        .padding(.horizontal)
                    }
                    .frame(height: 300)
                    .background(Color.white.opacity(0.8))
                    .cornerRadius(15)
                    .padding(.horizontal)
                }
                
                NavigationLink(
                    destination: CourseMapView(
                        playInOrder: playInOrder,
                        selectedHoles: Array(selectedHoles)
                    )
                ) {
                    Text("Start Round")
                        .font(.title3.bold())
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(15)
                        .padding(.horizontal)
                }
                
                Spacer()
            }
            .navigationTitle("Course Options")
        }
    }
}

#Preview {
    OptionsScreen()
}

