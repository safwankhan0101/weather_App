//
//  welcomeView.swift
//  weartherdemo
//
//  Created by Apple Orchard on 26/10/2025.
//

import SwiftUI
import CoreLocationUI
struct welcomeView: View {
    @EnvironmentObject var locationManager: LocationManager
    var body: some View {
        VStack {
            VStack(spacing: 20){
                Text("Welcome to the Weather App")
                    .bold()
                    .font(.title)
                Text("please share your your current location to get the weather in our area")
                    .padding()
            }
            .multilineTextAlignment(.center)
            .padding()
            LocationButton(.shareCurrentLocation){
                locationManager.requstLocation()
            }
            .cornerRadius(30)
            .symbolVariant(.fill)
            .foregroundStyle(.white)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    welcomeView()
}
