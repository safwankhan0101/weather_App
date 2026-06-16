//
//  locationManager.swift
//  weartherdemo
//
//  Created by Apple Orchard on 26/10/2025.
//

import Foundation
import CoreLocation

class LocationManager: NSObject, CLLocationManagerDelegate, ObservableObject {
    let manager = CLLocationManager()
    
    @Published var location: CLLocationCoordinate2D?
    @Published var isLoading: Bool = false
    
    override init() {
        super.init()
        manager.delegate = self
        
    }
    
    func requstLocation() {
        isLoading = true
        manager.requestLocation()
    }
    
    func LocationManager(_ mananger: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        location = locations.first?.coordinate
        isLoading = false
    }
    
    func LocationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
       
        print("Error getting location", error)
        isLoading = false
    }
}
