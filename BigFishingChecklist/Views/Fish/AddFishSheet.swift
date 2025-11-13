import SwiftUI

struct AddFishSheet: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var viewModel: FishViewModel
    
    @State private var name = ""
    @State private var quantity = ""
    @State private var catchDescription = ""
    @State private var selectedImage: UIImage?
    
    @FocusState private var isFocused: Bool
    
    private var canSave: Bool {
        !name.isEmpty && !quantity.isEmpty && Int(quantity) != nil
    }
    
    var body: some View {
        NavigationStack {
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
                }
            }
            .onTapGesture {
                isFocused = false
            }
            .navigationTitle("Add Catch")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveCatch()
                    }
                    .disabled(!canSave)
                }
            }
        }
    }
    
    private func saveCatch() {
        guard let quantityValue = Int(quantity) else { return }
        
        let fishCatch = FishCatch(
            name: name,
            quantity: quantityValue,
            catchDescription: catchDescription.isEmpty ? nil : catchDescription
        )
        viewModel.addCatch(fishCatch, image: selectedImage)
        dismiss()
    }
}

#Preview {
    AddFishSheet(viewModel: FishViewModel())
}

