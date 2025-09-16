//
//  SpecialistView.swift
//  SpecialistApp
//
//  Created by Jr . on 9/16/25.
//

import SwiftUI

struct Category: Identifiable {
    var id: UUID = UUID()
    var name: String
    var systemImage: String
}

let sampleCategories: [Category] = [
    Category(name: "Nails", systemImage: "hand.raised"),
    Category(name: "Lashes", systemImage: "eye"),
    Category(name: "Eyebrows", systemImage: "eyebrow"),
    Category(name: "Hair", systemImage: "scissors"),
]

struct CategoryItem: View {
    let category: Category
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
           let circleFill = isSelected ? Color.background : Color.background.opacity(0.15)
           let iconColor  = isSelected ? Color.white : Color.background

           return Button(action: onTap) {
               VStack(spacing: 8) {
                   ZStack {
                       Circle()
                           .fill(circleFill)
                           .frame(width: 80, height: 80)

                       Image(systemName: category.systemImage)
                           .resizable()
                           .scaledToFit()
                           .frame(width: 36, height: 36)
                           .foregroundStyle(iconColor)
                   }

                   Text(category.name)
                       .font(.footnote)
                       .foregroundStyle(.primary)
               }
           }
           .buttonStyle(.plain)
       }
}


#Preview{
   CategoryItem(
    category: sampleCategories[0], isSelected: false, onTap: {}
   )
}
