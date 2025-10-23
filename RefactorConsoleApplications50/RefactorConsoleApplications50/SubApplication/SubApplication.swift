//
//  SubApplication.swift
//  RefactorConsoleApplications50
//
//  Created by Андрей Завадский on 20.10.2025.
//

class SubApplication {
    
    let command: String
    let description: String
    let wellcomeMessage: String
    
    init(command: String, description: String, wellcomeMessage: String) {
        self.command = command
        self.description = description
        self.wellcomeMessage = wellcomeMessage
    }
    
    
        func run() {
            print(wellcomeMessage)
            
            while true {
                
                print("")
                print("---------------------------------------------------------")
                print("")
            }
        }
        
    
    
}
