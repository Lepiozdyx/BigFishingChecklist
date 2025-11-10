import SwiftUI

struct ChecklistCardView: View {
    let checklist: FishingChecklist
    let onDelete: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text(checklist.fishType)
                        .font(.headline)
                    Text(checklist.date.displayFormat)
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                Button(action: onDelete) {
                    Image(systemName: Constants.SFSymbols.delete)
                        .foregroundColor(.red)
                }
            }
            
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("What to Take")
                        .font(.subheadline)
                        .fontWeight(.medium)
                    
                    Spacer()
                    
                    Text("\(checklist.checkedCount)/\(checklist.totalCount)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
                
                ProgressView(value: checklist.progress)
                    .tint(.accentColor)
                
                ForEach(checklist.items) { item in
                    HStack {
                        Image(systemName: item.isChecked ? Constants.SFSymbols.checkmark : Constants.SFSymbols.circle)
                            .foregroundColor(item.isChecked ? .accentColor : .secondary)
                            .font(.caption)
                        Text(item.name)
                            .font(.caption)
                    }
                }
            }
        }
        .padding()
        .cardStyle()
    }
}

#Preview {
    ChecklistCardView(
        checklist: FishingChecklist(
            date: Date(),
            fishType: "Carp",
            items: [
                ChecklistItem(name: "Rod", isChecked: true),
                ChecklistItem(name: "Hooks", isChecked: true),
                ChecklistItem(name: "Reel", isChecked: false)
            ]
        ),
        onDelete: {}
    )
    .padding()
}

