//
//  CourseMapView.swift
//  DiscGolfChallenge
//
//  Created by McKenzie, Cameron - Student on 10/24/25.
//

import SwiftUI
import MapKit

struct HolePinView: View {
    let hole: Hole
    
    var body: some View {
        VStack(spacing: 2) {
            Text(hole.name)
                .font(.caption2)
                .bold()
                .foregroundColor(.white)
                .padding(4)
                .background(Color.black.opacity(0.6))
                .cornerRadius(4)
            
            Image(systemName: "flag.fill")
                .foregroundColor(.red)
                .font(.title2)
        }
    }
}

struct CourseMapView: View {
    var playInOrder: Bool
    var selectedHoles: [Int]
    
    @State private var currentHoleIndex = 0
    @State private var showingBasket = false
    @State private var showHoleInfo = false
    @State private var showScoreSheet = false
    
    @AppStorage("holeScores") private var storedScoresData: Data = Data()
    @State private var scores: [Int] = Array(repeating: 0, count: 18)
    let pars = Array(repeating: 3, count: 18)
    
    @State var camera: MapCameraPosition = .automatic
    
    var holesToShow: [Hole] {
        playInOrder ? holes : holes.filter { selectedHoles.contains($0.id) }
    }
    
    var currentHole: Hole? {
        guard holesToShow.indices.contains(currentHoleIndex) else { return nil }
        return holesToShow[currentHoleIndex]
    }
    
    let holeInfo: [(String, Int, Int)] = [
        ("Hole 1", 3, 318), ("Hole 2", 3, 480), ("Hole 3", 3, 308), ("Hole 4", 3, 415),
        ("Hole 5", 3, 449), ("Hole 6", 3, 294), ("Hole 7", 3, 426), ("Hole 8", 3, 358),
        ("Hole 9", 3, 404), ("Hole 10", 3, 339), ("Hole 11", 3, 276), ("Hole 12", 3, 387),
        ("Hole 13", 3, 322), ("Hole 14", 3, 403), ("Hole 15", 3, 415), ("Hole 16", 3, 408),
        ("Hole 17", 3, 614), ("Hole 18", 3, 386)
    ]
    
    var totalScore: Int {
        scores.reduce(0, +)
    }
    
    var body: some View {
        VStack {
            Map(position: $camera) {
                ForEach(holesToShow) { hole in
                    Annotation(hole.name, coordinate: hole.tee) {
                        HolePinView(hole: hole)
                    }
                    Annotation("Basket", coordinate: hole.basket) {
                        Image(systemName: "circle.fill")
                            .foregroundColor(.green.opacity(0.4))
                            .font(.title3)
                    }
                }
            }
            
            HStack {
                Button("Next") {
                    guard let hole = currentHole else { return }
                    
                    if !showingBasket {
                        camera = .region(MKCoordinateRegion(
                            center: hole.basket,
                            latitudinalMeters: 100,
                            longitudinalMeters: 100
                        ))
                        showingBasket = true
                    } else {
                        if currentHoleIndex < holesToShow.count - 1 {
                            currentHoleIndex += 1
                            let nextHole = holesToShow[currentHoleIndex]
                            camera = .region(MKCoordinateRegion(
                                center: nextHole.tee,
                                latitudinalMeters: 100,
                                longitudinalMeters: 100
                            ))
                        }
                        showingBasket = false
                    }
                }
                .buttonStyle(.borderedProminent)
                
                Button("Hole Info") {
                    showHoleInfo = true
                }
                .buttonStyle(.bordered)
                
                Button("Scores") {
                    showScoreSheet = true
                }
                .buttonStyle(.bordered)
                
                Button("Restart Round") {
                    currentHoleIndex = 0
                    scores = Array(repeating: 0, count: 18)
                    showingBasket = false
                    if let firstHole = holesToShow.first {
                        camera = .region(MKCoordinateRegion(
                            center: firstHole.tee,
                            latitudinalMeters: 100,
                            longitudinalMeters: 100
                        ))
                    }
                    saveScores()
                }
                .buttonStyle(.bordered)
                .tint(.red)
            }
            .padding()
        }
        .mapStyle(.imagery)
        .edgesIgnoringSafeArea(.all)
        .navigationTitle("Course Map")
        .onAppear {
            loadScores()
            if let firstHole = currentHole {
                camera = .region(MKCoordinateRegion(
                    center: firstHole.tee,
                    latitudinalMeters: 100,
                    longitudinalMeters: 100
                ))
            }
        }
        .sheet(isPresented: $showHoleInfo) {
            VStack {
                Text("Hole Info")
                    .font(.title)
                    .bold()
                    .padding()
                
                List(holeInfo, id: \.0) { hole in
                    HStack {
                        Text(hole.0).bold()
                        Spacer()
                        Text("Par \(hole.1)")
                        Text("\(hole.2) ft")
                            .foregroundColor(.gray)
                    }
                    .padding(.vertical, 4)
                }
            }
        }
        .sheet(isPresented: $showScoreSheet) {
            VStack(spacing: 20) {
                if let hole = currentHole {
                    Text(hole.name)
                        .font(.title)
                        .bold()
                        .padding(.top)
                    
                    HStack {
                        Text("Par \(pars[currentHoleIndex])")
                            .bold()
                        Spacer()
                        TextField("Score", value: $scores[currentHoleIndex], formatter: NumberFormatter())
                            .keyboardType(.numberPad)
                            .frame(width: 60)
                            .multilineTextAlignment(.center)
                            .padding(6)
                            .background(scoreColor(for: scores[currentHoleIndex], par: pars[currentHoleIndex]).opacity(0.2))
                            .cornerRadius(8)
                            .onChange(of: scores[currentHoleIndex]) {
                                saveScores()
                            }
                    }
                    .padding(.horizontal, 30)
                    
                    Divider()
                    
                    HStack {
                        Text("Total Score:")
                            .font(.title3)
                            .bold()
                        Spacer()
                        Text("\(totalScore)")
                            .font(.title3)
                            .foregroundColor(.orange)
                    }
                    .padding(.horizontal, 30)
                    
                    Spacer()
                }
            }
            .presentationDetents([.medium])
        }
    }
    
    func scoreColor(for score: Int, par: Int) -> Color {
        if score == 0 { return .gray }
        if score < par { return .green }
        if score == par { return .blue }
        return .red
    }
    
    func saveScores() {
        if let data = try? JSONEncoder().encode(scores) {
            storedScoresData = data
        }
    }
    
    func loadScores() {
        if let loaded = try? JSONDecoder().decode([Int].self, from: storedScoresData) {
            scores = loaded
        }
    }
}

struct CourseMapView_Previews: PreviewProvider {
    static var previews: some View {
        CourseMapView(playInOrder: true, selectedHoles: [1, 3, 5])
    }
}
