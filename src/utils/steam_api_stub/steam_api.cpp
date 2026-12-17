//=========================================
// steam_api stub
//=========================================

#include <steam/steam_api.h>

S_API bool S_CALLTYPE SteamAPI_InitSafe()
{
	return false;
}

S_API void S_CALLTYPE SteamAPI_Shutdown()
{

}

S_API bool S_CALLTYPE SteamAPI_RestartAppIfNecessary(uint32 unOwnAppID)
{
	return false;
}

S_API const char *SteamAPI_GetSteamInstallPath()
{
	return NULL;
}

S_API HSteamPipe SteamAPI_GetHSteamPipe()
{
	return 0;
}

S_API HSteamUser SteamAPI_GetHSteamUser()
{
	return 0;
}

S_API void S_CALLTYPE SteamAPI_RegisterCallback(class CCallbackBase *pCallback, int iCallback)
{

}

S_API void S_CALLTYPE SteamAPI_UnregisterCallback(class CCallbackBase *pCallback)
{

}

S_API void Steam_RunCallbacks(HSteamPipe hSteamPipe, bool bGameServerCallbacks)
{

}

S_API void S_CALLTYPE SteamAPI_RunCallbacks()
{

}

S_API void S_CALLTYPE SteamAPI_RegisterCallResult(class CCallbackBase *pCallback, SteamAPICall_t hAPICall)
{

}

S_API void S_CALLTYPE SteamAPI_UnregisterCallResult(class CCallbackBase *pCallback, SteamAPICall_t hAPICall)
{

}

S_API void SteamAPI_SetTryCatchCallbacks(bool bTryCatchCallbacks)
{

}

S_API void S_CALLTYPE SteamAPI_WriteMiniDump(uint32 uStructuredExceptionCode, void *pvExceptionInfo, uint32 uBuildID)
{

}

S_API void S_CALLTYPE SteamAPI_SetMiniDumpComment(const char *pchMsg)
{

}

S_API void S_CALLTYPE SteamAPI_UseBreakpadCrashHandler(char const *pchVersion, char const *pchDate, char const *pchTime, bool bFullMemoryDumps, void *pvContext, PFNPreMinidumpCallback m_pfnPreMinidumpCallback)
{

}

S_API HSteamPipe GetHSteamPipe()
{
	return 0;
}

S_API HSteamUser GetHSteamUser()
{
	return 0;
}

S_API ISteamClient *S_CALLTYPE SteamClient()
{
	return NULL;
}

S_API void SteamInternal_ContextInit()
{

}

S_API void SteamInternal_FindOrCreateUserInterface()
{

}