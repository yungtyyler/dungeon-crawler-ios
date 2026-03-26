//
//  ContentView.swift
//  DungeonCrawler
//
//  Created by Tyler Varzeas on 3/20/26.
//

import SwiftUI

struct AttackResult {
    let damage: Int
    let isCrit: Bool
}

enum GameState {
    case notStarted
    case inProgress
    case won
    case lost
}

struct ContentView: View {
    let bridge = GameBridge();
    
    @State private var playerHP: Int32 = 0;
    @State private var enemyHP: Int32 = 0;
    @State private var log: String = "Press Start";
    @State private var gameState: GameState = .notStarted
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("Player Health: \(playerHP)");
            Text("Enemy Health: \(enemyHP)");
            
            Text(log)
                .padding()
            
            Button("Start Game") {
                bridge.startGame()
                playerHP = bridge.getPlayerHealth()
                enemyHP = bridge.getEnemyHealth()
                log = "Game Started"
                gameState = .inProgress
            }
            .disabled(gameState == .inProgress)
            
            Button("Attack") {
                guard gameState == .inProgress else {
                    log = "Start the game first"
                    return
                }

                guard let playerResult = bridge.playerAttack(),
                      let damageNum = playerResult["damage"] as? NSNumber,
                      let critNum = playerResult["isCrit"] as? NSNumber else {
                    log = "Error reading attack data"
                    return
                }

                let damage = damageNum.intValue
                let crit = critNum.boolValue

                var logText = crit ? "💥 CRIT! You dealt \(damage)" : "You dealt \(damage)"

                if bridge.isEnemyAlive() {
                    if let enemyResult = bridge.enemyAttack(),
                       let enemyDamageNum = enemyResult["damage"] as? NSNumber,
                       let enemyCritNum = enemyResult["isCrit"] as? NSNumber {

                        let enemyDamage = enemyDamageNum.intValue
                        let enemyCrit = enemyCritNum.boolValue

                        let enemyText = enemyCrit
                            ? "💥 Enemy CRIT! dealt \(enemyDamage)"
                            : "Enemy dealt \(enemyDamage)"

                        logText += "\n\(enemyText)"
                    }
                }

                log = logText

                playerHP = bridge.getPlayerHealth()
                enemyHP = bridge.getEnemyHealth()

                // Win/Lose check
                if !bridge.isPlayerAlive() {
                    log = "💀 You died!"
                    gameState = .lost
                } else if !bridge.isEnemyAlive() {
                    log = "🎉 You win!"
                    gameState = .won
                }
            }
            .disabled(gameState != .inProgress)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
