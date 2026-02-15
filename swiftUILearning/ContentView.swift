//
//  ContentView.swift
//  swiftUILearning
//
//  Created by Mac on 09/06/25.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @State private var navigate = false

    var body: some View {
        NavigationStack {
            VStack {
                MainUIView().frame(width: 300, height: 500) // Set the frame to match UIView
                    .border(Color.gray)
                Text("Book Your Flight").bold().font(.headline)
                    
//                HStack{
//                    Text("with")
//                    Text("MP Connectivity")
//                    Text("- Your journey starts here!")
//                }
                Spacer()
            }
            .navigationTitle("Deshboard View")
            .navigationDestination(isPresented: $navigate) {
                CustomTextField()
            }
        }
    }
}
struct MainUIView: UIViewRepresentable {
    func makeUIView(context: Context) -> UIView {
        let mainView = UIView(frame: CGRect(x: 10, y: 10, width: 300, height: 500))
        mainView.backgroundColor = .blue // Add styling or subviews if needed
        return mainView
    }

    func updateUIView(_ uiView: UIView, context: Context) {
        // Update view if needed
    }
}
struct CustomTextField: View {
    @State private var Fname: String = ""
    
    var body: some View {
        VStack(spacing: 20){
           // Section(header: Text("Enter your name")) {
            Text("Enter your name").bold()
                
                TextField("Your name", text: $Fname)
                    .textFieldStyle(.roundedBorder)
                    .autocapitalization(.words)
                    .padding(.vertical)
           // Text("Your name is \(Fname)")
            
        }
       
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
