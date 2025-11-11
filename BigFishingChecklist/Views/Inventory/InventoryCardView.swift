import SwiftUI

struct InventoryCardView: View {
    let item: InventoryItem
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            if let imageName = item.imageName,
               let image = PhotoManager.shared.loadPhoto(named: imageName) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 80, height: 80)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            } else {
                Image(systemName: Constants.SFSymbols.photoPlaceholder)
                    .font(.system(size: 40))
                    .foregroundColor(.secondary)
                    .frame(width: 80, height: 80)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(item.name)
                    .font(.headline)
                Text("Quantity: \(item.quantity)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                Text(item.itemDescription ?? "")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            Image(systemName: Constants.SFSymbols.change)
                .foregroundColor(.secondary)
                .font(.subheadline)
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

