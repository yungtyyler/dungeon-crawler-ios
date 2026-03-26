//
//  Untitled.swift
//  DungeonCrawler
//
//  Created by Tyler Varzeas on 3/20/26.
//
#import <Foundation/Foundation.h>

@interface GameBridge : NSObject
    
    // Stat Getters
    -(int)getPlayerHealth;
    -(int)getEnemyHealth;

    -(int)getPlayerLevel;
    -(int)getPlayerXP;
    -(int)getPlayerXPToNextLevel;

    // Game Actions
    -(void)startGame;
    -(void)spawnNewEnemy;
    -(void)awardExperience:(int)amount;

    - (NSDictionary *)playerAttack;
    - (NSDictionary *)enemyAttack;

    -(BOOL)isPlayerAlive;
    -(BOOL)isEnemyAlive;

@end
