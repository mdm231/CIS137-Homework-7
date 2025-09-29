//
//  ContentView.swift
//  Homework 7
//
//  Created by Mike McGlinchy on 9/26/25.
//

import SwiftUI

//Create a custom alignmentID
extension VerticalAlignment {
    enum MidAccountAndName: AlignmentID {
        static func defaultValue(in d: ViewDimensions) -> CGFloat{
            d[.top]
        }
    }
    static let midAccountAndName =
   VerticalAlignment(MidAccountAndName.self)
    
}


struct ContentView: View {
    var body: some View {
        //Use the custom alignment in the HStack
        HStack(alignment: .midAccountAndName){
        
        VStack (alignment: .leading)
            {
                Image("Mike2022")
                
                    .resizable()
                    .frame(width: 150, height: 150)
         
                VStack(alignment: .leading){
                    Text("Mike\nMcGlinchy")
                    //Apply the alignmentGuide to align this view
                        .alignmentGuide(.midAccountAndName){
                            d in d[VerticalAlignment.top]
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)   //align left edge
                        .font(.title)
                        .frame(width: 150)
                        .foregroundStyle(.blue.gradient)
                        .fontDesign(.serif)
                }
            }
                    HStack{
                        Text("Bio: I'm an Electronics Maintenance Technician with the SFMTA.  Duties include maintaining subway and cable car SCADA systems and subway platform signs and train control equipment.")
                          //Apply the alignmentGuide to align this view
                            .alignmentGuide(.midAccountAndName){
                            d in d[VerticalAlignment.top]
                        }
                    }
            
            .padding()
        }
    }
}

#Preview {
    ContentView()
}


