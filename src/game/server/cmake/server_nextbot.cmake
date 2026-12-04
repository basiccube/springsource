# NextBot AI

set(SERVER_NEXTBOT_DEFINES
	SERVER_NEXT_BOTS
)

set(SERVER_NEXTBOT_INCLUDES
	NextBot
)

set(SERVER_NEXTBOT_SRC
	NextBot/NextBot.cpp
	NextBot/NextBotManager.cpp
	NextBot/NextBotGroundLocomotion.cpp
	NextBot/simple_bot.cpp
	${SHARED_DIR}/sharedfunctorutils.cpp
	
	# Interfaces
	NextBot/NextBotBodyInterface.cpp
	NextBot/NextBotComponentInterface.cpp
	NextBot/NextBotIntentionInterface.cpp
	NextBot/NextBotInterface.cpp
	NextBot/NextBotLocomotionInterface.cpp
	NextBot/NextBotVisionInterface.cpp
	
	# Path
	NextBot/Path/NextBotChasePath.cpp
	NextBot/Path/NextBotPath.cpp
	NextBot/Path/NextBotPathFollow.cpp
	
	# Player
	NextBot/Player/NextBotPlayerBody.cpp
	NextBot/Player/NextBotPlayerLocomotion.cpp
	NextBot/Player/NextBotPlayer.cpp
)