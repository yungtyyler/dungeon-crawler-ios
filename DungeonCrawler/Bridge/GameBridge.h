//
//  Untitled.swift
//  DungeonCrawler
//
//  Created by Tyler Varzeas on 3/20/26.
//
#import <Foundation/Foundation.h>

@interface GameBridge : NSObject

    -(void)startGame;
    
    -(int)getPlayerHealth;
    -(int)getEnemyHealth;

    - (NSDictionary *)playerAttack;
    - (NSDictionary *)enemyAttack;

    -(BOOL)isPlayerAlive;
    -(BOOL)isEnemyAlive;

@end
