//
//  UserDataProvider.swift
//  RefactorConsoleApplications50
//
//  Created by Андрей Завадский on 25.10.2025.
//

class UserDataProvider {
    
   static func string(_ description: String) -> String {
        while true {
            print(description)
            if let string = readLine() {
                return string
            }
            continue
        }
        
    }
    
   static func int(_ description: String) -> Int {
        while true {
            print(description)
            if let string = readLine(), let value = Int(string) {
                return value
            }
            print("Вы должны ввести целое число")
            continue
        }
    }
    
   static func double(_ description: String) -> Double {
        while true {
            print(description)
            if let string = readLine(), let value = Double(string) {
                return value
            }
            print("Вы должны ввести число с плавающей точкой")
            continue
        }
    }
    
}
