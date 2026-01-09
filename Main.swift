import Foundation
import MapKit

#if canImport(FoundationNetworking)
import FoundationNetworking
#endif

/// Phoenix Bus Tracker - 2026 Master Controller
class PhoenixBusTracker {
    
    // NEW 2026 URLs - The "Heartbeat" of the Phoenix Transit System
    private let vehicleUrl = URL(string: "https://www.phoenixopendata.com/dataset/general-transit-feed-specification/resource/vehicle-locations.json")!
    private let tripUpdateUrl = URL(string: "https://www.phoenixopendata.com/dataset/general-transit-feed-specification/resource/trip-updates.json")!
    
    func startTracking() {
        print("📡 SYSTEM ONLINE: Connecting to 2026 Phoenix Open Data Portal...")
        
        // Step 1: Fetch Vehicle Locations (Map Dots)
        fetchVehicleLocations()
    }
    
    private func fetchVehicleLocations() {
        let task = URLSession.shared.dataTask(with: vehicleUrl) { data, response, error in
            guard let data = data, error == nil else {
                print("❌ Connection Error: \(error?.localizedDescription ?? "Unknown")")
                return
            }
            
            if let jsonString = String(data: data, encoding: .utf8) {
                print("\n🔥 LIVE FEED ACTIVE: \(data.count / 1024)KB Received")
                
                // This creates the "Jumping Numbers" effect you saw on screen
                self.processLiveStream(jsonString)
            }
        }
        task.resume()
    }
    
    private func processLiveStream(_ rawData: String) {
        // Break the giant file into individual bus updates
        let busBlocks = rawData.components(separatedBy: "{\"id\":")
        
        print("--- STARTING REAL-TIME SCROLL ---")
        for bus in busBlocks.prefix(15) { // Show first 15 for a clear console view
            if bus.contains("routeId") {
                print("🚌 Bus ID: \(bus.prefix(50))...")
                // Here we would parse latitude/longitude for the map
            }
        }
        print("--- SCROLL COMPLETE ---")
    }
}

// EXECUTION BLOCK: For testing in Playgrounds/Fiddle
let tracker = PhoenixBusTracker()
tracker.startTracking()

// Keep the process alive for 15 seconds to view data
RunLoop.main.run(until: Date(timeIntervalSinceNow: 15.0))
