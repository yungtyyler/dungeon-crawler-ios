//
//  GameBridge.mm
//  DungeonCrawler
//
//  Created by Tyler Varzeas on 3/20/26.
//

#import "GameBridge.h"
#import "GameEngine.hpp"

@implementation GameBridge {
    Character player;
    Character enemy;
}

- (int)getPlayerHealth {
    return player.health;
}

- (int)getEnemyHealth {
    return enemy.health;
}

- (int)getPlayerLevel {
    return player.level;
}

- (int)getPlayerXP {
    return player.experience;
}

- (int)getPlayerXPToNextLevel {
    return player.experienceToLevel;
}

- (void)awardExperience:(int)amount {
    gainExperience(player, amount);
}

- (void)startGame {
    player = createPlayer();
    enemy = createEnemy();
}

- (void)spawnNewEnemy {
    enemy = createEnemy();
}

- (NSDictionary *)playerAttack {
    AttackResult result = performAttack(player, enemy);
    
    return @{
        @"damage": @(result.damage),
        @"isCrit": @(result.isCrit)
    };
}

- (NSDictionary *)enemyAttack {
    AttackResult result = performAttack(enemy, player);
    
    return @{
        @"damage": @(result.damage),
        @"isCrit": @(result.isCrit)
    };
}

- (BOOL)isPlayerAlive {
    return isAlive(player);
}

- (BOOL)isEnemyAlive {
    return isAlive(enemy);
}

@end
