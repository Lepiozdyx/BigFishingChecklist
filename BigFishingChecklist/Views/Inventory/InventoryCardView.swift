import SwiftUI

struct InventoryCardView: View {
    let item: InventoryItem
    
    var body: some View {
        HStack(spacing: 12) {
            if let imageName = item.imageName,
               let image = PhotoManager.shared.loadPhoto(named: imageName) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 100, height: 100)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            } else {
                Image(systemName: Constants.SFSymbols.photoPlaceholder)
                    .font(.system(size: 40))
                    .foregroundColor(.secondary)
                    .frame(width: 100, height: 100)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(item.name)
                    .font(.headline)
                Text("Quantity: \(item.quantity)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.secondary)
                .font(.caption)
        }
        .padding()
        .cardStyle()
    }
}

#Preview {
    InventoryCardView(
        item: InventoryItem(name: "Fishing Rod", quantity: 2, itemDescription: "High quality rod")
    )
    .padding()
}

