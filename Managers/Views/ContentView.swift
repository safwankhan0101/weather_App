//
//  ContentView.swift
//  weartherdemo
//
//  Created by Apple Orchard on 26/10/2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject var locationManger = LocationManager()
    var weatherManager =  WeatherManager()
    @State var weather: ResponseBody?
    var body: some View {
        VStack {
            if let lacation = locationManger.location {
                
                if let weather = weather {
                    weatherView(weather: weather)
                }else{
                    LoadingView()
                        .task {
                            do {
                                weather = try await weatherManager.getCurrentWeather(latitude: lacation.latitude, longitude: lacation.longitude)
                            } catch {
                                print("Error getting weather \(error)")
                            }
                        }
                }
            }else{
                if locationManger.isLoading  {
                    LoadingView()
                }else{
                    welcomeView()
                        .environmentObject(locationManger)
                }
            }
        }
        .background(Color(hue: 0.662, saturation: 0.789, brightness: 0.342))
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}
