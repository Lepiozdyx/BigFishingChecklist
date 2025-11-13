import SwiftUI
import PhotosUI

struct PhotoPickerButton: View {
    @Binding var selectedImage: UIImage?
    let placeholder: String
    
    @State private var selectedItem: PhotosPickerItem?
    
    var body: some View {
        PhotosPicker(selection: $selectedItem, matching: .images) {
            if let selectedImage = selectedImage {
                Image(uiImage: selectedImage)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 100, height: 100)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            } else {
                VStack {
                    Image(systemName: Constants.SFSymbols.photoPlaceholder)
                        .font(.system(size: 40))
                        .foregroundColor(.secondary)
                    Text(placeholder)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .frame(width: 100, height: 100)
                .background(Color(.systemGray6))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            }
        }
        .buttonStyle(.plain)
        .shadow(radius: 3, x: 1, y: 1)
        .onChange(of: selectedItem) { _, newItem in
            Task {
                if let data = try? await newItem?.loadTransferable(type: Data.self),
                   let image = UIImage(data: data) {
                    selectedImage = image
                }
            }
        }
    }
}

#Preview {
    PhotoPickerButton(selectedImage: .constant(nil), placeholder: "Add Photo")
}



