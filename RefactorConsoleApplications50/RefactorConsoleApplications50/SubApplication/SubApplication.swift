//
//  SubApplication.swift
//  RefactorConsoleApplications50
//
//  Created by Андрей Завадский on 20.10.2025.
//

enum SubApplicationActionRESULT {
    case resume
    case exit
}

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
                let result = runAction()
                
                if result == .exit {
                    return
                }
                
                print("---------------------------------------------------------")
                print("")
            }
        }
        
    func runAction() -> SubApplicationActionRESULT {
        .resume
    }
    
}
