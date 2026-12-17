//
//  Login.swift
//  SwiftUiPractice
//
//  Created by Venkata Yaswanth on 17/12/26.
//

//
//  ContentView.swift
//  SwiftUiPractice
//
//  Created by Venkata Yaswanth on 16/12/26.
//

import SwiftUI

struct Login: View {
    @State var email:String=""
    @State var password:String=""
    @State var message:String=""
    var body: some View {
        VStack {
            Text("Welcome Back")
            Text("please login to continue")
            TextField("enter email:",text: $email)
            TextField("enter password",text: $password)
            Button("login"){
               
                if email.isEmpty || password.isEmpty{
                    message="please fill the email and password"
                }else{
                    message="login successful"
                }
            }
            .background(Color.blue)
            .padding(20)
            .foregroundStyle(.white)
            Text(message)
            Button("clear"){
                email=""
                password=""
                message=""
            }
            .background(Color.red)
            .foregroundStyle(.white)
            .padding(20)
            
            
        }
        
    }
}

#Preview {
    ContentView()
}
