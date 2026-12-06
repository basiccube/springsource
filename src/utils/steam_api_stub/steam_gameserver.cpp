//=========================================
// steam_gameserver stub
//=========================================

#include <steam/steam_gameserver.h>

S_API ISteamClient *g_pSteamClientGameServer = NULL;

S_API bool SteamGameServer_InitSafe(
	uint32 unIP,
	uint16 usSteamPort,
	uint16 usGamePort,
	uint16 usQueryPort,
	EServerMode eServerMode,
	const char *pchVersionString
)
{
	return false;
}

S_API void SteamGameServer_Shutdown()
{

}

S_API void SteamGameServer_RunCallbacks()
{

}

S_API HSteamPipe SteamGameServer_GetHSteamPipe()
{
	return 0;
}

S_API HSteamUser SteamGameServer_GetHSteamUser()
{
	return 0;
}

S_API int SteamGameServer_GetIPCCallCount()
{
	return 0;
}