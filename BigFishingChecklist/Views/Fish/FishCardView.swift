import SwiftUI

struct FishCardView: View {
    let fishCatch: FishCatch
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            if let imageName = fishCatch.imageName,
               let image = PhotoManager.shared.loadPhoto(named: imageName) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 80, height: 80)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            } else {
                Image(systemName: Constants.SFSymbols.fish)
                    .font(.system(size: 40))
                    .foregroundColor(.secondary)
                    .frame(width: 80, height: 80)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(fishCatch.name)
                    .font(.headline)
                Text("Quantity: \(fishCatch.quantity)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                Text(fishCatch.catchDescription ?? "")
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
    FishCardView(
        fishCatch: FishCatch(name: "Bass", quantity: 3, catchDescription: "Great catch today!")
    )
    .padding()
}



