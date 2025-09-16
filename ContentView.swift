//
//  ContentView.swift
//  SpecialistApp
//
//  Created by Jr . on 9/9/25.
//

import SwiftUI

struct ContentView: View {
    
    @State private var selectedCategory: Category? = nil
    
    let sampleCategories: [Category] = [
        Category(
            name: "Nails",
            systemImage: "hand.raised"),
        Category(
            name: "Lashes",
            systemImage: "eye"),
        Category(
            name: "Eyebrows",
            systemImage: "eyebrow"),
        Category(
            name: "Hair",
            systemImage: "scissors")
    ]
    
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
    
    var body: some View {
        ZStack{
            Color.background
                .ignoresSafeArea() //make it cover the whole screen
           
            VStack{
                
                //MARK: - Title and search Box
                VStack{
                    Text("Find Your \n Beauty Specialist!")
                        .font(.title)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(Color.surface)
                        .fontWeight(.bold)
                    TextField("Search for beauty specialist...", text: .constant(""))
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                } // END: - Title and search Box
                .padding(.horizontal, 40)
                .padding(.bottom, 30)
                
                //MARK: - Categories and Specialist
                VStack{
                    
                    // MARK: - Categories
                    VStack{
                        HStack{
                            Text("Categories")
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Spacer()
                            
                            NavigationLink(destination: EmptyView()){
                                Text("See All")
                                    .foregroundStyle(Color.background)
                                    .font(.headline)
                            }
                            
                        }
                        .padding(.horizontal, 20)
                        
                        ScrollView(.horizontal, showsIndicators: false){
                            HStack(spacing: 20){
                                ForEach(sampleCategories, id: \.id) { cat in
                                    CategoryItem(
                                        category: cat,
                                        isSelected: selectedCategory?.id == cat.id
                                    ) {
                                        selectedCategory = (selectedCategory?.id == cat.id) ? nil : cat
                                    }
                                }

                            }
                        }
                    } // END: - Categories
                    
                    // MARK: - Top Specialist
                    VStack(alignment: .leading, spacing: 20){
                        Text("Top Specialists")
                            .font(.title2)
                            .fontWeight(.bold)
                            
                        ScrollView{
                            VStack(spacing: 30){
                                ForEach(specialists){ specialist in
                                    CategoryView(specialist: specialist)
                                }
                            }
                            
                        
                        }
                    } // END: - Top Specialist
                    .padding(.horizontal)
                } // END: - Categories and Specialist
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.surface)
                
                
            }
        } // END: Zstack
        
        
    }//END: Body
}//END: ContentView

#Preview {
    ContentView()
}
