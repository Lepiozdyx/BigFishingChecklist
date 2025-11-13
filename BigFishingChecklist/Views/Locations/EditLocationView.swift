import SwiftUI
import MapKit

struct EditLocationView: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var viewModel: LocationViewModel
    let location: Location
    
    @State private var name: String
    @State private var latitude: Double?
    @State private var longitude: Double?
    @State private var locationDescription: String
    @State private var selectedImage: UIImage?
    @State private var hasExistingImage: Bool
    @State private var showingDeleteAlert = false
    
    @FocusState private var isFocused: Bool
    
    init(viewModel: LocationViewModel, location: Location) {
        self.viewModel = viewModel
        self.location = location
        _name = State(initialValue: location.name)
        _latitude = State(initialValue: location.latitude)
        _longitude = State(initialValue: location.longitude)
        _locationDescription = State(initialValue: location.locationDescription ?? "")
        _hasExistingImage = State(initialValue: location.imageName != nil)
        
        if let imageName = location.imageName,
           let image = PhotoManager.shared.loadPhoto(named: imageName) {
            _selectedImage = State(initialValue: image)
        }
    }
    
    private var canSave: Bool {
        !name.isEmpty
    }
    
    var body: some View {
        Form {
            Section {
                TextField("Location Name", text: $name)
                    .focused($isFocused)
            }
            
            Section("Map") {
                MapPinSelector(latitude: $latitude, longitude: $longitude, userLocation: nil)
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
                
                if selectedImage != nil {
                    Button("Remove Photo") {
                        selectedImage = nil
                    }
                    .foregroundColor(.red)
                    .buttonStyle(.plain)
                }
            }
            
            Section {
                Button("Delete Location") {
                    showingDeleteAlert = true
                }
                .foregroundColor(.red)
                .buttonStyle(.plain)
            }
        }
        .onTapGesture {
            isFocused = false
        }
        .navigationTitle("Edit Location")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") {
                    saveChanges()
                }
                .disabled(!canSave)
            }
        }
        .alert("Delete Location", isPresented: $showingDeleteAlert) {
            Button("Cancel", role: .cancel) {}
            Button("Delete", role: .destructive) {
                viewModel.deleteLocation(location)
                dismiss()
            }
        } message: {
            Text("Are you sure you want to delete this location?")
        }
    }
    
    private func saveChanges() {
        let updatedLocation = Location(
            id: location.id,
            name: name,
            latitude: latitude,
            longitude: longitude,
            locationDescription: locationDescription.isEmpty ? nil : locationDescription,
            imageName: location.imageName
        )
        
        let deleteOldImage = hasExistingImage && selectedImage == nil
        viewModel.updateLocation(updatedLocation, image: selectedImage, deleteOldImage: deleteOldImage)
        dismiss()
    }
}

#Preview {
    NavigationStack {
        EditLocationView(
            viewModel: LocationViewModel(),
            location: Location(name: "Lake Paradise", latitude: 37.7749, longitude: -122.4194)
        )
    }
}

