import SwiftUI

struct EditFishView: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var viewModel: FishViewModel
    let fishCatch: FishCatch
    
    @State private var name: String
    @State private var quantity: String
    @State private var catchDescription: String
    @State private var selectedImage: UIImage?
    @State private var hasExistingImage: Bool
    @State private var showingDeleteAlert = false
    
    @FocusState private var isFocused: Bool
    
    init(viewModel: FishViewModel, fishCatch: FishCatch) {
        self.viewModel = viewModel
        self.fishCatch = fishCatch
        _name = State(initialValue: fishCatch.name)
        _quantity = State(initialValue: String(fishCatch.quantity))
        _catchDescription = State(initialValue: fishCatch.catchDescription ?? "")
        _hasExistingImage = State(initialValue: fishCatch.imageName != nil)
        
        if let imageName = fishCatch.imageName,
           let image = PhotoManager.shared.loadPhoto(named: imageName) {
            _selectedImage = State(initialValue: image)
        }
    }
    
    private var canSave: Bool {
        !name.isEmpty && !quantity.isEmpty && Int(quantity) != nil
    }
    
    var body: some View {
        Form {
            Section {
                TextField("Fish Name/Type", text: $name)
                    .focused($isFocused)
                TextField("Quantity Caught", text: $quantity)
                    .keyboardType(.numberPad)
                    .focused($isFocused)
            }
            
            Section("Description") {
                TextEditor(text: $catchDescription)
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
                Button("Delete Catch") {
                    showingDeleteAlert = true
                }
                .foregroundColor(.red)
                .buttonStyle(.plain)
            }
        }
        .onTapGesture {
            isFocused = false
        }
        .navigationTitle("Edit Catch")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") {
                    saveChanges()
                }
                .disabled(!canSave)
            }
        }
        .alert("Delete Catch", isPresented: $showingDeleteAlert) {
            Button("Cancel", role: .cancel) {}
            Button("Delete", role: .destructive) {
                viewModel.deleteCatch(fishCatch)
                dismiss()
            }
        } message: {
            Text("Are you sure you want to delete this catch?")
        }
    }
    
    private func saveChanges() {
        guard let quantityValue = Int(quantity) else { return }
        
        let updatedCatch = FishCatch(
            id: fishCatch.id,
            name: name,
            quantity: quantityValue,
            catchDescription: catchDescription.isEmpty ? nil : catchDescription,
            imageName: fishCatch.imageName
        )
        
        let deleteOldImage = hasExistingImage && selectedImage == nil
        viewModel.updateCatch(updatedCatch, image: selectedImage, deleteOldImage: deleteOldImage)
        dismiss()
    }
}

#Preview {
    NavigationStack {
        EditFishView(
            viewModel: FishViewModel(),
            fishCatch: FishCatch(name: "Bass", quantity: 3, catchDescription: "Great catch!")
        )
    }
}

