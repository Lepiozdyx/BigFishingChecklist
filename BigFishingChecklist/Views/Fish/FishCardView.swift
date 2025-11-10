import SwiftUI

struct FishCardView: View {
    let fishCatch: FishCatch
    
    var body: some View {
        HStack(spacing: 12) {
            if let imageName = fishCatch.imageName,
               let image = PhotoManager.shared.loadPhoto(named: imageName) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 100, height: 100)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            } else {
                Image(systemName: Constants.SFSymbols.fish)
                    .font(.system(size: 40))
                    .foregroundColor(.secondary)
                    .frame(width: 100, height: 100)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(fishCatch.name)
                    .font(.headline)
                Text("Quantity: \(fishCatch.quantity)")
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
    FishCardView(
        fishCatch: FishCatch(name: "Bass", quantity: 3, catchDescription: "Great catch today!")
    )
    .padding()
}

