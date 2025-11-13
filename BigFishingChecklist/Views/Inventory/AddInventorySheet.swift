import SwiftUI

struct AddInventorySheet: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var viewModel: InventoryViewModel
    
    @State private var name = ""
    @State private var quantity = ""
    @State private var itemDescription = ""
    @State private var selectedImage: UIImage?
    
    @FocusState private var isFocused: Bool
    
    private var canSave: Bool {
        !name.isEmpty && !quantity.isEmpty && Int(quantity) != nil
    }
    
    var body: some View {
        NavigationStack {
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
                }
            }
            .onTapGesture {
                isFocused = false
            }
            .navigationTitle("Add Item")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveItem()
                    }
                    .disabled(!canSave)
                }
            }
        }
    }
    
    private func saveItem() {
        guard let quantityValue = Int(quantity) else { return }
        
        let item = InventoryItem(
            name: name,
            quantity: quantityValue,
            itemDescription: itemDescription.isEmpty ? nil : itemDescription
        )
        viewModel.addItem(item, image: selectedImage)
        dismiss()
    }
}

#Preview {
    AddInventorySheet(viewModel: InventoryViewModel())
}

