//
//  ExitSubApplication.swift
//  RefactorConsoleApplications50
//
//  Created by Андрей Завадский on 20.10.2025.
//
import Foundation

class ExitSubApplication: SubApplication {
    override var command: String { "q" }
    override var description: String { "выйти из приложения" }
    
    override func run() {
        exit(0)
    }
}
