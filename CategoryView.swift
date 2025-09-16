//
//  CategoryView.swift
//  SpecialistApp
//
//  Created by Jr . on 9/9/25.
//

import SwiftUI

struct Specialist: Identifiable {
    var id: UUID = UUID()
    var name: String
    let specialty: String
    let salaryRange: String
    let rating: Double
    let image: String
}



struct CategoryView: View {
    
    let specialist: Specialist
    
    var body: some View {
        HStack {
            Image(systemName: specialist.image)
                .resizable()
                .scaledToFit()
                .frame(width: 40)
                .clipShape(Circle())
                .foregroundStyle(Color.background)
            
            VStack(alignment: .leading) {
                Text(specialist.name)
                    .font(.headline)
                    .foregroundStyle(Color.background)
                
                Text(specialist.specialty)
                    .font(.caption)
                    
                Text(specialist.salaryRange)
                    .font(.caption)
                    .foregroundStyle(Color.secondary)
            }
            
            Spacer()
            
            VStack {
                HStack{
                    Image(systemName: "star.fill")
                        .foregroundStyle(Color.yellow)
                    Text(String(specialist.rating))
                        .font(.caption)
                        .fontWeight(.bold)
                        
                }
                Button(action:{}) {
                    Text("Book")
                        .foregroundStyle(Color.white)
                        .fontWeight(.bold)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 2)
                        .background(Color.background)
                        .cornerRadius(10)
                }
                
            }
        } //END: HStack
        .frame(maxWidth: .infinity, minHeight: 100, maxHeight: 100)
        .padding(.horizontal, 10)
        .background(Color.white.opacity(0.8))
        .cornerRadius(10)
    }
}

#Preview {
    let specialists: [Specialist] = [
        Specialist(
            name: "John Doe",
            specialty: "Lashes",
            salaryRange: "$100 - $200",
            rating: 4.5,
            image: "person.crop.circle"),
        Specialist(
            name: "Jane Doe",
            specialty: "Hair",
            salaryRange: "$200 - $300",
            rating: 4.2,
            image: "person.crop.circle"),
        Specialist(
            name: "Jon Doe",
            specialty: "Nails",
            salaryRange: "$100 - $200",
            rating: 4.6,
            image: "person.crop.circle"),
        Specialist(
            name: "Jill Doe",
            specialty: "Makeup",
            salaryRange: "$200 - $300",
            rating: 4.4,
            image: "person.crop.circle"),
        Specialist(
            name: "Jonas Doe",
            specialty: "Waxing",
            salaryRange: "$100 - $200",
            rating: 4.3,
            image: "person.crop.circle"),
    ]
    CategoryView(specialist: specialists[0])
}
