//
//  ContentView.swift
//  DiceRoller
//
//  Created by Mohsin khan on 05/12/2025.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    @Environment(\.modelContext) var modelContext
    @Query(
        sort: \Roll.date,
        order: .reverse,
    )
    private var rolls: [Roll]
    
    let diceType = [4 , 6 , 8 , 12 , 20]
    @State private var selectedDiceType = 6
    
    @State private var result = 0
    let dice = Dice(sides: 6)
    
    var mostRolledValue : Int?{
        let grouped = Dictionary(grouping: rolls, by: { $0.value })
        let sorted = grouped.sorted { $0.value.count > $1.value.count }
        return sorted.first?.key
    }
    
    @State private var rotation = 0.0
    
    var body: some View {
        VStack(spacing : 20){
            Picker("Select Dice Type" , selection: $selectedDiceType){
                ForEach(diceType , id: \.self){ type in
                    Text("\(type) Sided Dice")
                }
            }
            Text("\(result)")
                .font(.largeTitle)
                .bold()
                .frame(width: 70 , height: 70)
                .background(.brown)
                .cornerRadius(10)
                .rotation3DEffect(.degrees(rotation), axis: (x: 0, y: 1, z: 0))
                .animation(.easeInOut(duration: 0.8), value: rotation)
            Button("Roll Dice"){
                
                rotation += 360
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3){
                    
                    let dice = Dice(sides: selectedDiceType)
                    result = dice.roll()
                    
                    let newRoll = Roll(value: result, sides: selectedDiceType , date: Date())
                    modelContext.insert(newRoll)
                    
                    do{
                        try modelContext.save()
                        print("saved")
                    }catch{
                        print("Fail to save \(error.localizedDescription)")
                    }
                }
                
            }
            .padding()
            .background(Color.blue)
            .foregroundColor(.white)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            
            VStack(alignment: .leading, spacing: 10){
                Text("Roll History")
                    .font(.headline)
                    .padding(.leading)
                Text("Total Rolls : \(rolls.count)")
                    .font(.subheadline)
                    .foregroundStyle(.gray)
                    .padding(.leading)
                if let most = mostRolledValue{
                    Text("Most Rolled \(most)")
                        .font(.subheadline)
                        .foregroundStyle(.gray)
                        .padding(.leading)
                }
                List{
                    ForEach(rolls.prefix(10) , id: \.self){ roll in
                    HStack{
                        Text("\(roll.sides) sides : \(roll.value)")
                        Spacer()
                        Text(roll.date , style: .time)
                            .foregroundColor(.gray)
                            .font(.footnote)
                    }
                }
                .onDelete(perform: deleteRoll)
            }
                .frame(height: 200)
            }
        }
        .padding()
    }
    func deleteRoll(at offsets : IndexSet){
        for index in offsets{
            let roll = rolls[index]
            modelContext.delete(roll)
        }
    }
}

#Preview {
    ContentView()
}
