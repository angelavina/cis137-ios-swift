/*
 
 Final Project
 Angel Avina
 December 11, 2026
 
 */


//  This is "VIEW"


import SwiftUI


let data = Bundle.main.decode([FinalProject.Subject].self, from: "data.json")

struct gdtDetail: View{
    
    let symbol: FinalProject.Subject
    
    var body: some View{
        List{
            VStack(spacing: 25){
                Image(symbol.imageName)
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                
              Divider()
                
                VStack(alignment: .leading, spacing: 25){
                    
                    HStack(spacing: 10){
                        Text("Name:").bold()
                        Text(symbol.name)
                        
                    }
                    
                    Divider()
                    
                        Text("Description:").bold()
                        Text(symbol.description)
                        .fixedSize(horizontal: false, vertical: true)
                }
                
            }
        }
        .navigationTitle("Sybmol Details")

        }
    }

struct PositionView: View {
    
    @StateObject var viewModel = FinalProjectStore()
    
    var body: some View {
        VStack(alignment: .leading){
            
            HStack{
                    Text("Acceptable Position Tolerance:")
                TextField("Enter a number", value: $viewModel.positionData.tolPass, format: .number)
                                .keyboardType(.decimalPad)
                                .textFieldStyle(.roundedBorder)
            }.padding()
            
            HStack{
                    Text("Basic X Value:")
                TextField("Enter a number", value: $viewModel.positionData.basicX, format: .number)
                                .keyboardType(.decimalPad)
                                .textFieldStyle(.roundedBorder)
            }.padding()
        
        HStack{
                Text("Basic Y Value:")
            TextField("Enter a number", value: $viewModel.positionData.basicY, format: .number)
                            .keyboardType(.decimalPad)
                            .textFieldStyle(.roundedBorder)
        }.padding()
            
            HStack{
                    Text("Measured X value:")
                TextField("Enter a number", value: $viewModel.positionData.measuredX, format: .number)
                                .keyboardType(.decimalPad)
                                .textFieldStyle(.roundedBorder)
            }.padding()
            
            HStack{
                    Text("Measured Y value:")
                TextField("Enter a number", value: $viewModel.positionData.measuredY, format: .number)
                                .keyboardType(.decimalPad)
                                .textFieldStyle(.roundedBorder)
            }.padding()
        
            HStack{
                Text("Calculated True Position:")
                    .bold()
                Text(String(format: "%.4f", viewModel.Super))
                    .foregroundStyle(viewModel.pfSTATE)

            }.padding()
        }  
        .navigationTitle("Calculate True Position")
        .navigationBarTitleDisplayMode(.inline)

    }
}
 


struct BonusView: View {
    
    @StateObject var viewModel = FinalProjectStore()

    var body: some View {
        VStack(alignment: .leading){
             
            HStack{
                Text("Material Condition:")
                Text("\(viewModel.bonusData.matlC)")
                    .bold()
                    .contextMenu {
                        Button(action: {
                            viewModel.bonusData.matlC = "MMC"
                        }){
                            HStack{
                                Text("MMC")
                            }
                        }
                        
                        Button(action: {
                            viewModel.bonusData.matlC = "LMC"
                        }){
                            HStack{
                                Text("LMC")
                            }
                        }
                    }
            } .padding()
                 
             
            HStack{
                Text("Feature Type:")
                Text("\(viewModel.bonusData.featureType)")
                    .bold()
                    .contextMenu {
                        Button(action: {
                            viewModel.bonusData.featureType = "Internal"
                        }){
                            HStack{
                                Text("Internal Feature")
                            }
                        }
                        
                        Button(action: {
                            viewModel.bonusData.featureType = "External"
                        }){
                            HStack{
                                Text("External Feature")
                            }
                        }
                    }
            } .padding()
             
        
        HStack{
                Text("Upper Tolerance:")
            TextField("Enter a number", value: $viewModel.bonusData.upperT, format: .number)
                            .keyboardType(.decimalPad)
                            .textFieldStyle(.roundedBorder)
        }.padding()
            
            HStack{
                    Text("Lower Tolerance:")
                TextField("Enter a number", value: $viewModel.bonusData.lowerT, format: .number)
                                .keyboardType(.decimalPad)
                                .textFieldStyle(.roundedBorder)
            }.padding()
            
            HStack{
                    Text("Nominal Size:")
                TextField("Enter a number", value: $viewModel.bonusData.nominalS, format: .number)
                                .keyboardType(.decimalPad)
                                .textFieldStyle(.roundedBorder)
            }.padding()
            
            HStack{
                    Text("Actual Size:")
                TextField("Enter a number", value: $viewModel.bonusData.actualS, format: .number)
                                .keyboardType(.decimalPad)
                                .textFieldStyle(.roundedBorder)
            }.padding()
        
            HStack{
                Text("Calculated Bonus:")
                    .bold()
                Text(String(format: "%.4f", viewModel.BONUS))
            }.padding()
        }
            .navigationTitle("Calculate Bonus Tolerance")
            .navigationBarTitleDisplayMode(.inline)

    }
}


struct VirtualConditionView: View {
    
    @StateObject var viewModel = FinalProjectStore()

    var body: some View {
        VStack(alignment: .leading){
            HStack{
                Text("Material Condition:")
                Text("\(viewModel.virtualData.matlC)")
                    .bold()
                    .contextMenu {
                        Button(action: {
                            viewModel.virtualData.matlC = "MMC"
                        }){
                            HStack{
                                Text("MMC")
                            }
                        }
                        
                        Button(action: {
                            viewModel.virtualData.matlC = "LMC"
                        }){
                            HStack{
                                Text("LMC")
                            }
                        }
                    }
            } .padding()
                 
             
            HStack{
                Text("Feature Type:")
                Text("\(viewModel.virtualData.featureType)")
                    .bold()
                    .contextMenu {
                        Button(action: {
                            viewModel.virtualData.featureType = "Internal"
                        }){
                            HStack{
                                Text("Internal Feature")
                            }
                        }
                        
                        Button(action: {
                            viewModel.virtualData.featureType = "External"
                        }){
                            HStack{
                                Text("External Feature")
                            }
                        }
                    }
            } .padding()
             
        
        HStack{
                Text("Upper Tolerance:")
            TextField("Enter a number", value: $viewModel.virtualData.upperT, format: .number)
                            .keyboardType(.decimalPad)
                            .textFieldStyle(.roundedBorder)
        }.padding()
            
            HStack{
                    Text("Lower Tolerance:")
                TextField("Enter a number", value: $viewModel.virtualData.lowerT, format: .number)
                                .keyboardType(.decimalPad)
                                .textFieldStyle(.roundedBorder)
            }.padding()
            
            HStack{
                    Text("Nominal Size:")
                TextField("Enter a number", value: $viewModel.virtualData.nominalS, format: .number)
                                .keyboardType(.decimalPad)
                                .textFieldStyle(.roundedBorder)
            }.padding()
            
            HStack{
                    Text("Actual Size:")
                TextField("Enter a number", value: $viewModel.virtualData.geometricT, format: .number)
                                .keyboardType(.decimalPad)
                                .textFieldStyle(.roundedBorder)
            }.padding()
        
            HStack{
                Text("Calculated Virtual Condition:")
                    .bold()
                Text(String(format: "%.4f", viewModel.Virtual))
            }.padding()
        }
            .navigationTitle("Calculate Virtual Condition")
            .navigationBarTitleDisplayMode(.inline)

    }
}




struct ContentView: View {
    var body: some View {
        TabView{
            
            NavigationView{
                List{
                    ForEach(data){ section in
                        NavigationLink(destination: gdtDetail(symbol: section))
                        {
                            HStack(spacing: 45){
                                Image(section.imageName)
                                    .resizable()
                                    .frame(width: 75, height: 75)
                                Text(section.name)
                                    .font(.title)
                            }
                        }
                    }
                }
                .navigationTitle("GD&T Symbols")
            } .tabItem{
                Image(systemName: "list.bullet")
                Text("Symbols")
            }
            
            
            NavigationView{
                List {
                    NavigationLink(destination: PositionView()){
                        Text("Calculate True Position")
                            .font(.title)
                    }
                    NavigationLink(destination: BonusView()){
                        Text("Calculate Bonus Tolerance")
                            .font(.title)
                    }
                    NavigationLink(destination: VirtualConditionView()){
                        Text("Calculate Virtual Condition")
                            .font(.title)
                    }
                }
                .navigationTitle("GD&T Calculations")
                
            }.tabItem{
                    Image(systemName: "gear")
                    Text("Calculations")
                }
        }
    }
}
  
#Preview {
    ContentView()
}
