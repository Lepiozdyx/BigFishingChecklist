import SwiftUI

struct EditInventoryView: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var viewModel: InventoryViewModel
    let item: InventoryItem
    
    @State private var name: String
    @State private var quantity: String
    @State private var itemDescription: String
    @State private var selectedImage: UIImage?
    @State private var hasExistingImage: Bool
    @State private var showingDeleteAlert = false
    
    @FocusState private var isFocused: Bool
    
    init(viewModel: InventoryViewModel, item: InventoryItem) {
        self.viewModel = viewModel
        self.item = item
        _name = State(initialValue: item.name)
        _quantity = State(initialValue: String(item.quantity))
        _itemDescription = State(initialValue: item.itemDescription ?? "")
        _hasExistingImage = State(initialValue: item.imageName != nil)
        
        if let imageName = item.imageName,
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
                TextField("Name", text: $name)
                    .focused($isFocused)
                TextField("Quantity", text: $quantity)
                    .keyboardType(.numberPad)
                    .focused($isFocused)
            }
            
            Section("Description") {
                TextEditor(text: $itemDescription)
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
                Button("Delete Item") {
                    showingDeleteAlert = true
                }
                .foregroundColor(.red)
                .buttonStyle(.plain)
            }
        }
        .onTapGesture {
            isFocused = false
        }
        .navigationTitle("Edit Item")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button("Save") {
                    saveChanges()
                }
                .disabled(!canSave)
            }
        }
        .alert("Delete Item", isPresented: $showingDeleteAlert) {
            Button("Cancel", role: .cancel) {}
            Button("Delete", role: .destructive) {
                viewModel.deleteItem(item)
                dismiss()
            }
        } message: {
            Text("Are you sure you want to delete this item?")
        }
    }
    
    private func saveChanges() {
        guard let quantityValue = Int(quantity) else { return }
        
        let updatedItem = InventoryItem(
            id: item.id,
            name: name,
            quantity: quantityValue,
            itemDescription: itemDescription.isEmpty ? nil : itemDescription,
            imageName: item.imageName
        )
        
        let deleteOldImage = hasExistingImage && selectedImage == nil
        viewModel.updateItem(updatedItem, image: selectedImage, deleteOldImage: deleteOldImage)
        dismiss()
    }
}

#Preview {
    NavigationStack {
        EditInventoryView(
            viewModel: InventoryViewModel(),
            item: InventoryItem(name: "Fishing Rod", quantity: 2, itemDescription: "High quality rod")
        )
    }
}

