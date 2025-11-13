import SwiftUI
import MapKit

struct AddLocationSheet: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var viewModel: LocationViewModel
    @StateObject private var locationManager = LocationManager()
    
    @State private var name = ""
    @State private var latitude: Double?
    @State private var longitude: Double?
    @State private var locationDescription = ""
    @State private var selectedImage: UIImage?
    
    @FocusState private var isFocused: Bool
    
    private var canSave: Bool {
        !name.isEmpty
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Location Name", text: $name)
                        .focused($isFocused)
                }
                
                Section("Map") {
                    MapPinSelector(
                        latitude: $latitude,
                        longitude: $longitude,
                        userLocation: locationManager.userLocation
                    )
                }
                
                Section("Description") {
                    TextEditor(text: $locationDescription)
                        .frame(minHeight: 100)
                        .focused($isFocused)
                }
                
                Section("Image") {
                    HStack {
                        Spacer()
                        PhotoPickerButton(selectedImage: $selectedImage, placeholder: "Add Photo")
                        Spacer()
                    }
                }
            }
            .onTapGesture {
                isFocused = false
            }
            .navigationTitle("Add Location")
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
                if locationManager.authorizationStatus == .notDetermined {
                    locationManager.requestLocationPermission()
                } else if locationManager.authorizationStatus == .authorizedWhenInUse ||
                          locationManager.authorizationStatus == .authorizedAlways {
                    locationManager.requestLocation()
                }
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveLocation()
                    }
                    .disabled(!canSave)
                }
            }
        }
    }
    
    private func saveLocation() {
        let location = Location(
            name: name,
            latitude: latitude,
            longitude: longitude,
            locationDescription: locationDescription.isEmpty ? nil : locationDescription
        )
        viewModel.addLocation(location, image: selectedImage)
        dismiss()
    }
}

struct MapPinSelector: View {
    @Binding var latitude: Double?
    @Binding var longitude: Double?
    let userLocation: CLLocationCoordinate2D?
    
    @State private var position: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194),
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
        )
    )
    
    init(latitude: Binding<Double?>, longitude: Binding<Double?>, userLocation: CLLocationCoordinate2D?) {
        _latitude = latitude
        _longitude = longitude
        self.userLocation = userLocation
        
        if let lat = latitude.wrappedValue, let lon = longitude.wrappedValue {
            _position = State(initialValue: .region(
                MKCoordinateRegion(
                    center: CLLocationCoordinate2D(latitude: lat, longitude: lon),
                    span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
                )
            ))
        } else if let userLoc = userLocation {
            _position = State(initialValue: .region(
                MKCoordinateRegion(
                    center: userLoc,
                    span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
                )
            ))
        }
    }
    
    var body: some View {
        VStack {
            Map(position: $position) {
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
            .onMapCameraChange { context in
                let center = context.region.center
                latitude = center.latitude
                longitude = center.longitude
            }
            .onChange(of: userLocation) { _, newLocation in
                if let location = newLocation, latitude == nil, longitude == nil {
                    position = .region(
                        MKCoordinateRegion(
                            center: location,
                            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
                        )
                    )
                    latitude = location.latitude
                    longitude = location.longitude
                }
            }
            
            if let lat = latitude, let lon = longitude {
                HStack {
                    Text("Lat: \(lat, specifier: "%.6f")")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Spacer()
                    Text("Lon: \(lon, specifier: "%.6f")")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            } else {
                Text("Move the map to set a location")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
    }
}

#Preview {
    AddLocationSheet(viewModel: LocationViewModel())
}

