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
    @State private var playerLevel: Int32 = 1;
    @State private var playerXP: Int32 = 0;
    @State private var playerXPToNextLevel: Int32 = 100;
    
    @State private var log: String = "Press Start";
    @State private var gameState: GameState = .notStarted
    
    var body: some View {
        VStack(spacing: 20) {
            VStack {
                Text("Level \(playerLevel) Crawler")
                    .font(.headline)
                Text("HP: \(playerHP)")
                Text("XP: \(playerXP) / \(playerXPToNextLevel)")
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .padding()
            .background(Color.blue.opacity(0.1))
            .cornerRadius(10)
            
            VStack {
                Text("Enemy")
                    .font(.headline)
                Text("HP: \(enemyHP)")
            }
            .padding()
            .background(Color.red.opacity(0.1))
            .cornerRadius(10)
            
            Text(log)
                .padding()
            
            Button(gameState == .won ? "Next Battle" : "Start Game") {
                if gameState == .notStarted || gameState == .lost {
                    bridge.startGame()
                    log = "Game Started. Good luck, Crawler!"
                } else if gameState == .won {
                    bridge.spawnNewEnemy()
                    log = "A new enemy approaches!"
                }
                
                playerHP = bridge.getPlayerHealth()
                enemyHP = bridge.getEnemyHealth()
                playerLevel = bridge.getPlayerLevel()
                playerXP = bridge.getPlayerXP()
                playerXPToNextLevel = bridge.getPlayerXPToNextLevel()
                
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
                    bridge.awardExperience(50)
                    
                    log = "🎉 You win! Gained 50 XP."
                    gameState = .won
                    
                    playerLevel = bridge.getPlayerLevel()
                    playerXP = bridge.getPlayerXP()
                    playerXPToNextLevel = bridge.getPlayerXPToNextLevel()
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
