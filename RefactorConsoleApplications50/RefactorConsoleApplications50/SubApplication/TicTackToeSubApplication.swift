//
//  TicTackToeSubApplication.swift
//  RefactorConsoleApplications50
//
//  Created by Андрей Завадский on 20.10.2025.
//

class TicTackToeSubApplication: SubApplication {
    private var filed = TicTackToeField(size: 0)
    init() {
        super.init(
            command: "ttt",
            description: "запустить крестики нолики",
            wellcomeMessage: "Добро пожаловать в подпрограмму крестики нолики"
        )
    }

    override func runAction() -> SubApplicationActionRESULT {
        guard let player1 = TicTackToePlayer.makePlayer(symbol: .x, description: "Введите имя первого игрока") else {
            return .resume
        }
        
        guard let player2 = TicTackToePlayer.makePlayer(symbol: .o, description: "Введите имя игрока") else {
            return .resume
        }
        
        
            let fieldSize = UserDataProvider.int("Введите размер игрового поля")
            guard fieldSize > 0 else {
                print("Вы ввели неверный размер игрового поля")
                return .resume
            }
            
        filed = TicTackToeField(size: fieldSize)
        filed.printToConsole()
            
            var winnerSymbol: TicTackToeFieldSymbol?
            while true {
                playerTurn(player: player1)
                filed.printToConsole()
                if let symbol = filed.checkFilled() {
                    winnerSymbol = symbol
                    break
                }
                if filed.isAllTurnsDone {
                    break
                }
                
                playerTurn(player: player2)
                filed.printToConsole()
                if let symbol = filed.checkFilled() {
                    winnerSymbol = symbol
                    break
                }
                if filed.isAllTurnsDone {
                    break
                }
            }
            
        if winnerSymbol == player1.symbol {
            print("Победил: \(player1.name)")
        } else if winnerSymbol == player2.symbol {
            print("Победил: \(player2.name)")
            } else {
                print("Игра окончилась вничью")
            }
            
            let shouldStartNewGame = UserDataProvider.string("Если хотите начать новую игру, введите - да")
        
        return shouldStartNewGame == "да" ? .resume : .exit
            
        
    }
    
    private func playerTurn(player: TicTackToePlayer) {
        
        while true {
            print("\(player.name) делает ход:")
            let row = UserDataProvider.int("Введите номер строки")
            let column = UserDataProvider.int("Введите номер столбца")
            let result = filed.set(symbol: player.symbol, row: row, column: column)
            
            switch result {
            case .incorrectRow:
                print("Введен неверный номер строки")
                continue
            case .incorrectColumn:
                print("Введен неверный номер столбца")
                continue
            case .turnAlreadyComplited:
                print("Такой ход уже был")
                continue
            case .success:
                break
            }
        }
    }
    
}

private enum TicTackToeFieldSymbol: String {
    case empty = " "
    case x = "X"
    case o = "O"
}

private struct TicTackToePlayer {
    let name: String
    let symbol: TicTackToeFieldSymbol
    
    static func makePlayer(
        symbol: TicTackToeFieldSymbol,
        description: String
        ) -> TicTackToePlayer? {
            let name = UserDataProvider.string(description)
            guard !name.isEmpty else {
                print("Вы ввели неверное имя игрока")
                return nil
            }
            return TicTackToePlayer(name: name, symbol: symbol)
        }
    }


private enum TicTackToeFieldSetResult {
    case incorrectRow
    case incorrectColumn
    case turnAlreadyComplited
    case success
}

private struct TicTackToeField {
    private var field: [[TicTackToeFieldSymbol]]
    
    init(size: Int) {
        field = [[TicTackToeFieldSymbol]]()
        for _ in 0..<size {
            var row = [TicTackToeFieldSymbol]()
            for _ in 0..<size {
                row.append(.empty)
            }
            field.append(row)
        }
    }
    
    func printToConsole() {
        let fieldSize = field.count
        var fieldFormattedString = ""
        for row in field {
            fieldFormattedString += "|"
            for cell in row {
                fieldFormattedString += "\(cell.rawValue)|"
            }
            fieldFormattedString += "\n"
            for _ in 0..<(fieldSize * 2 + 1) {
                fieldFormattedString += "-"
            }
            fieldFormattedString += "\n"
        }
        print(fieldFormattedString)
    }
    
    subscript(row: Int, column: Int) -> TicTackToeFieldSymbol? {
        guard
            row > 0, row <= field.count,
            column > 0, column <= field.count
        else { return nil }
        
        let rowInArray = row - 1
        let columnInArray = column - 1
        
        return field[rowInArray][columnInArray]
    }
    
    mutating func set(symbol: TicTackToeFieldSymbol, row: Int, column: Int) -> TicTackToeFieldSetResult {
        guard row > 0, row <= field.count else { return .incorrectRow }
        guard column > 0, column <= field.count else { return .incorrectColumn }
        let rowInArray = row - 1
        let columnInArray = column - 1
        
        guard field[rowInArray][columnInArray] == .empty else {
            return .turnAlreadyComplited
        }
        
        field[rowInArray][columnInArray] = symbol
        
        return .success
    }
    
    func checkFilled() -> TicTackToeFieldSymbol? {
        return checkRowsFilled()
            ?? checkColumnFilled()
            ?? checkFirstDiagonalFilled()
            ?? checkSecondDiagonalFilled()
    }

    private func checkSecondDiagonalFilled() -> TicTackToeFieldSymbol? {
        let fieldSize = field.count
        let lastIndex = fieldSize - 1
        let firstSymbol = field[0][lastIndex]
        guard firstSymbol != .empty else { return nil }
        var isWin = true
        for i in 0..<fieldSize {
            if field[i][lastIndex - i] != firstSymbol {
                isWin = false
                break
            }
        }
        if isWin {
            return firstSymbol
        }
        
        return nil
    }

    private func checkFirstDiagonalFilled() -> TicTackToeFieldSymbol? {
        let fieldSize = field.count
        let firstSymbol = field[0][0]
        
        guard firstSymbol != .empty else {
            return nil
        }
        
        var isWin = true
        for i in 0..<fieldSize {
            if field[i][i] != firstSymbol {
                isWin = false
                break
            }
        }
        if isWin {
            return firstSymbol
        }
        
        return nil
    }

    private func checkColumnFilled() -> TicTackToeFieldSymbol? {
        let fieldSize = field.count
        
        for i in 0..<fieldSize {
            let firstSymbol = field[0][i]
            if firstSymbol == .empty {
                continue
            }
            var isWin = true
            for j in 0..<fieldSize{
                if field[j][i] != firstSymbol {
                    isWin = false
                    break
                }
            }
            if isWin {
                return firstSymbol
            }
        }
        return nil
    }

    private func checkRowsFilled() -> TicTackToeFieldSymbol? {
        let fieldSize = field.count
        
        for i in 0..<fieldSize {
            let firstSymbol = field[i][0]
            if firstSymbol == .empty {
                continue
            }
            var isWin = true
            for j in 0..<fieldSize{
                if field[i][j] != firstSymbol {
                    isWin = false
                    break
                }
            }
            if isWin {
                return firstSymbol
            }
        }
        return nil
    }
    
    var isAllTurnsDone: Bool {
        for row in field {
            for cell in row {
                if cell == .empty {
                    return false
                }
            }
        }
        return true
    }
    
}
