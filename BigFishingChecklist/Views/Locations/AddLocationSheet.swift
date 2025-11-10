import SwiftUI
import MapKit

struct AddLocationSheet: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var viewModel: LocationViewModel
    
    @State private var name = ""
    @State private var latitude: Double?
    @State private var longitude: Double?
    @State private var locationDescription = ""
    @State private var selectedImage: UIImage?
    @State private var region = MKCoordinateRegion(
        center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194),
        span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
    )
    
    private var canSave: Bool {
        !name.isEmpty
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Location Name", text: $name)
                }
                
                Section("Map") {
                    MapPinSelector(latitude: $latitude, longitude: $longitude)
                }
                
                Section("Description") {
                    TextEditor(text: $locationDescription)
                        .frame(minHeight: 100)
                }
                
                Section("Image") {
                    HStack {
                        Spacer()
                        PhotoPickerButton(selectedImage: $selectedImage, placeholder: "Add Photo")
                        Spacer()
                    }
                }
            }
            .navigationTitle("Add Location")
            .navigationBarTitleDisplayMode(.inline)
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
    
    @State private var position: MapCameraPosition = .region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 37.7749, longitude: -122.4194),
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
        )
    )
    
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

