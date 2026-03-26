//
//  GameEngine.cpp
//  DungeonCrawler
//
//  Created by Tyler Varzeas on 3/20/26.
//

#include "GameEngine.hpp"
#include <random>

// Create player with default stats
Character createPlayer() {
    return {
        1,      // Level
        0,      // XP
        100,    // XP to next level
        
        100,    // maxHealth
        100,    // Current health
        20,     // Attack
        10,     // Defense
        20,      // Crit rate
    };
};

// Create enemy with default stats
Character createEnemy() {
    return {
        1,
        0,
        0,      // enemies don’t level (for now)

        80,
        80,

        15,
        8,
        10
    };
};

bool isAlive(const Character& character) {
    return character.health > 0;
}

int getRandomNumber(int min, int max) {
    static std::random_device rd;
    static std::mt19937 gen(rd());
    std::uniform_int_distribution<> dist(min, max);
    return dist(gen);
}

// Attack logic
AttackResult performAttack(Character& attacker, Character& defender) {
    int baseDamage = getRandomNumber(attacker.attack - 5, attacker.attack + 5);
    
    int damage = baseDamage - (defender.defense / 2);
    
    if (damage < 1) {
        damage = 1;
    };
    
    int critRoll = getRandomNumber(1, 100);
    bool isCrit = critRoll <= attacker.critRate;
    
    if (isCrit) {
        damage *= 2;
    }
    
    defender.health -= damage;
    
    return { damage, isCrit };
};

void levelUp(Character& character) {
    character.level += 1;
    character.experienceToLevel += 50;
    
    character.maxHealth += 20;
    character.attack += 5;
    character.defense += 3;
    character.critRate += 2;

    character.health = character.maxHealth;
};

void gainExperience(Character& character, int amount) {
    character.experience += amount;
    
    while (character.experience >= character.experienceToLevel) {
        character.experience -= character.experienceToLevel;
        levelUp(character);
    }
};
