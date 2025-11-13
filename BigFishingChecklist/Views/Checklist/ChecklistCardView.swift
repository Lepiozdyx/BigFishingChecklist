import SwiftUI

struct ChecklistCardView: View {
    let checklist: FishingChecklist
    let onDelete: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 2){
                        Image(systemName: Constants.SFSymbols.fish)
                            .font(.caption2)
                            .foregroundStyle(.accent.opacity(0.5))
                        Text(checklist.fishType)
                            .font(.headline)
                    }
                    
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
                    Image(systemName: Constants.SFSymbols.inventory)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                    
                    Text("What to Take")
                        .font(.subheadline)
                        .fontWeight(.medium)
                    
                    Spacer()
                    
                    Text("\(checklist.checkedCount)/\(checklist.totalCount)")
                        .font(.subheadline)
                        .foregroundColor(.blue)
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



