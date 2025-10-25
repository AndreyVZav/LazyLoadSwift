//
//  ExitSubApplication.swift
//  RefactorConsoleApplications50
//
//  Created by Андрей Завадский on 20.10.2025.
//
import Foundation

class ExitSubApplication: SubApplication {
    init() {
        super.init(
            command: "q",
            description: "выйти из приложения",
            wellcomeMessage: "Прощай!")
    }
    
    //    override var command: String { "q" }
    //    override var description: String { "выйти из приложения" }
    
    override func runAction() -> SubApplicationActionRESULT {
        exit(0)
    }
}
