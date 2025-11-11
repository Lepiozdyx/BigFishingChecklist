import SwiftUI

struct EmptyStateView: View {
    let icon: String
    let description: String
    
    var body: some View {
        VStack {
            VStack(spacing: 20) {
                Image(systemName: icon)
                    .font(.system(size: 40))
                    .foregroundColor(.secondary)

                Text(description)
                    .font(.system(size: 16))
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .foregroundStyle(.ultraThinMaterial)
            )
            
            Spacer()
        }
    }
}

#Preview {
    EmptyStateView(
        icon: Constants.SFSymbols.checklist,
        description: "Create your first checklist to get started"
    )
    .padding()
}

