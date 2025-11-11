import SwiftUI
import MapKit

struct LocationCardView: View {
    let location: Location
    
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            if let imageName = location.imageName,
               let image = PhotoManager.shared.loadPhoto(named: imageName) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 80, height: 80)
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            } else if let lat = location.latitude, let lon = location.longitude {
                Map(initialPosition: .region(
                    MKCoordinateRegion(
                        center: CLLocationCoordinate2D(latitude: lat, longitude: lon),
                        span: MKCoordinateSpan(latitudeDelta: 0.01, longitudeDelta: 0.01)
                    )
                ), interactionModes: []) {
                    Annotation("", coordinate: CLLocationCoordinate2D(latitude: lat, longitude: lon)) {
                        Image(systemName: "mappin.circle.fill")
                            .foregroundColor(.red)
                    }
                }
                .frame(width: 100, height: 100)
                .clipShape(RoundedRectangle(cornerRadius: 8))
            } else {
                Image(systemName: Constants.SFSymbols.map)
                    .font(.system(size: 40))
                    .foregroundColor(.secondary)
                    .frame(width: 100, height: 100)
                    .background(Color(.systemGray6))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(location.name)
                    .font(.headline)
                if let lat = location.latitude, let lon = location.longitude {
                    Text("\(lat, specifier: "%.4f"), \(lon, specifier: "%.4f")")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                Text(location.locationDescription ?? "")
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
    LocationCardView(
        location: Location(name: "Lake Paradise", latitude: 37.7749, longitude: -122.4194, locationDescription: "Great fishing spot")
    )
    .padding()
}

