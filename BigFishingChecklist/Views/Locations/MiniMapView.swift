import SwiftUI
import MapKit

struct MiniMapView: View {
    @Binding var latitude: Double?
    @Binding var longitude: Double?
    let isInteractive: Bool
    
    @State private var region: MKCoordinateRegion
    @State private var position: MapCameraPosition
    
    init(latitude: Binding<Double?>, longitude: Binding<Double?>, isInteractive: Bool = true) {
        self._latitude = latitude
        self._longitude = longitude
        self.isInteractive = isInteractive
        
        let lat = latitude.wrappedValue ?? 37.7749
        let lon = longitude.wrappedValue ?? -122.4194
        
        let coordinate = CLLocationCoordinate2D(latitude: lat, longitude: lon)
        let span = MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
        
        _region = State(initialValue: MKCoordinateRegion(center: coordinate, span: span))
        _position = State(initialValue: .region(MKCoordinateRegion(center: coordinate, span: span)))
    }
    
    var body: some View {
        VStack {
            Map(position: $position, interactionModes: isInteractive ? .all : []) {
                if let lat = latitude, let lon = longitude {
                    Annotation("", coordinate: CLLocationCoordinate2D(latitude: lat, longitude: lon)) {
                        Image(systemName: "mappin.circle.fill")
                            .font(.title)
                            .foregroundColor(.red)
                    }
                }
            }
            .frame(height: 200)
            .cornerRadius(12)
            .onTapGesture { location in
                if isInteractive {
                    let coordinate = convertPoint(location)
                    latitude = coordinate.latitude
                    longitude = coordinate.longitude
                    updateMapPosition()
                }
            }
            
            if let lat = latitude, let lon = longitude {
                HStack {
                    Text("Latitude: \(lat, specifier: "%.6f")")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Spacer()
                    Text("Longitude: \(lon, specifier: "%.6f")")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            } else {
                Text("Tap on the map to set a location")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
    }
    
    private func convertPoint(_ location: CGPoint) -> CLLocationCoordinate2D {
        let lat = latitude ?? 37.7749
        let lon = longitude ?? -122.4194
        return CLLocationCoordinate2D(latitude: lat, longitude: lon)
    }
    
    private func updateMapPosition() {
        if let lat = latitude, let lon = longitude {
            let coordinate = CLLocationCoordinate2D(latitude: lat, longitude: lon)
            let span = MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
            position = .region(MKCoordinateRegion(center: coordinate, span: span))
        }
    }
}

#Preview {
    MiniMapView(latitude: .constant(37.7749), longitude: .constant(-122.4194))
        .padding()
}



