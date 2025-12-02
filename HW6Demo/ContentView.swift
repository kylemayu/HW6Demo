//
//  ContentView.swift
//  HW6Demo
//
//  Created by Kyle Mayuga on 12/1/25.
//

import SwiftUI

protocol Trainable {
    var type: String {get}
    var person: String {get}
    var description: String? {get}
    var duration: Int {get}
    var intensity: Int {get}
    
    func caloriesBurned() -> Int
}

struct Weightlifting: Trainable {
    let type = "Weightlifting"
    let person: String
    let description: String?
    let duration: Int
    let intensity: Int
    
    func caloriesBurned() -> Int {
        return duration * intensity / 2
    }
}

struct Cardio: Trainable {
    let type = "Cardio"
    let person: String
    let description: String?
    let duration: Int
    let intensity: Int
    
    func caloriesBurned() -> Int {
        return duration * intensity * 2
    }
}

struct Sports: Trainable {
    let type = "Sports"
    let person: String
    let description: String?
    let duration: Int
    let intensity: Int
    
    func caloriesBurned() -> Int {
        return duration * intensity
    }
}

struct ContentView: View {
    
    let activities: [Trainable] = [
        Sports(person: "Paul", description: "Tennis Match", duration: 50, intensity: 8),
        Cardio(person: "Ryan", description: "Stairmaster", duration: 40, intensity: 9),
        Weightlifting(person: "Kyle", description: nil, duration: 90, intensity: 10)
    ]
    
    var body: some View {
        NavigationView {
            List {
                ForEach(0..<activities.count, id: \.self) { i in
                    let item = activities[i]
                
                    VStack(alignment: .leading) {
                        
                        Text(item.person)
                            .font(.headline)

                        if let desc = item.description {
                            Text(desc)
                                .foregroundColor(.blue)
                        }
                        else {
                            Text("Unspecified \(item.type) Session")
                                .foregroundColor(.blue)
                        }
                        
                        Text("Duration: \(item.duration) minutes")
                            .foregroundColor(.cyan)
                        
                        Text("Intensity: \(item.intensity)")
                            .foregroundColor(.red)
                        
                        Text("Calories Burned: \(item.caloriesBurned())")
                            .foregroundColor(.orange)
                        
                    }
                    .padding(.vertical)
                }
            }
            .navigationTitle("Activity Log")
        }
    }
}

#Preview {
    ContentView()
}
