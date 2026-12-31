// version.h - the version of our edition of the game.  This is the only place to change it:
// it's shown in the menus, and players with different versions can't play together (net.h).
#ifndef SOULFU_VERSION_H
#define SOULFU_VERSION_H

#define GAME_VERSION_MAJOR 1
#define GAME_VERSION_MINOR 0        // 0 to 99

#define GAME_VERSION_TEXT_(x) #x
#define GAME_VERSION_TEXT(x) GAME_VERSION_TEXT_(x)
#define GAME_VERSION "SoulFu PT-BR v" GAME_VERSION_TEXT(GAME_VERSION_MAJOR) "." GAME_VERSION_TEXT(GAME_VERSION_MINOR)

#endif
