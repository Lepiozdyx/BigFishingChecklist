import SwiftUI
import MapKit

struct LocationCardView: View {
    let location: Location
    
    var body: some View {
        VStack(spacing: 0) {
            if let lat = location.latitude, let lon = location.longitude {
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
                .frame(height: 120)
                .clipped()
            } else if let imageName = location.imageName,
                      let image = PhotoManager.shared.loadPhoto(named: imageName) {
                       Image(uiImage: image)
                           .resizable()
                           .scaledToFill()
                           .frame(height: 120)
                           .clipped()
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(location.name)
                    .font(.headline)
                    .lineLimit(1)
                if let lat = location.latitude, let lon = location.longitude {
                    Text("\(lat, specifier: "%.4f"), \(lon, specifier: "%.4f")")
                        .font(.caption)
                        .foregroundColor(.secondary)
                        .lineLimit(1)
                }
                if let description = location.locationDescription, !description.isEmpty {
                    Text(description)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .lineLimit(2)
                }
                Spacer(minLength: 0)
            }
            .frame(height: 120)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(12)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 240)
        .cardStyle()
    }
}

#Preview {
    LocationCardView(
        location: Location(name: "Lake Paradise", latitude: 37.7749, longitude: -122.4194, locationDescription: "Great fishing spot")
    )
    .padding()
}

