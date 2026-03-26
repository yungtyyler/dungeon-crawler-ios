//
//  GameEngine.hpp
//  DungeonCrawler
//
//  Created by Tyler Varzeas on 3/20/26.
//

#pragma once

struct Character {
    int level;
    int experience;
    int experienceToLevel;
    
    int maxHealth;
    int health;
    
    int attack;
    int defense;
    int critRate;
};

struct AttackResult {
    int damage;
    bool isCrit;
};

Character createPlayer();
Character createEnemy();
AttackResult performAttack(Character& attacker, Character& defender);

bool isAlive(const Character& character);
void gainExperience(Character& character, int amount);
void levelUp(Character& character);
