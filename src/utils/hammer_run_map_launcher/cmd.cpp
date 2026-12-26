//==============================================================
// Commands
//==============================================================

#include "cmd.h"
#include <direct.h>
#include <windows.h>
#include <ctype.h>

#include <tier0/dbg.h>
#include <tier1/strtools.h>
#include <tier1/utlvector.h>

void RemoveQuotes(char *p)
{
	if (*p == '\"')
		V_strncpy(p, p + 1, V_strlen(p) - 1);
	if (p[V_strlen(p) - 1] == '\"')
		p[V_strlen(p) - 1] = '\0';
}

int Cmd_ChangeDirectory(char *path)
{
	RemoveQuotes(path);
	Msg("Changing current directory to '%s'\n", path);

	int drive = _getdrive();
	if (path[1] == ':')
	{
		int dr = toupper(*path);
		int ch = _chdrive(dr - 64);
		if (ch == -1)
			return -1;
	}

	int res = _chdir(path);
	if (res == -1)
	{
		Msg("Failed to change current directory: ");
		switch (errno)
		{
			case ENOENT:
				Msg("Couldn't find path %s\n", path);
				break;
			case EINVAL:
				Msg("Invalid paramater\n");
				break;
			default:
				Msg("Unknown error\n");
		}
		
		_chdrive(drive);
		return -1;
	}

	return 0;
}

int Cmd_CopyFile(char *src, char *dest)
{
	RemoveQuotes(src);
	RemoveQuotes(dest);

	Msg("Copying file '%s' to '%s'\n", src, dest);

	bool success = CopyFile(src, dest, false);
	return (success == 0);
}

int Cmd_RenameFile(char *src, char *dest)
{
	RemoveQuotes(src);
	RemoveQuotes(dest);

	Msg("Renaming file '%s' to '%s'\n", src, dest);

	bool success = MoveFile(src, dest);
	return (success == 0);
}

int Cmd_DeleteFile(char *p)
{
	RemoveQuotes(p);
	Msg("Deleting file '%s'\n", p);

	bool success = DeleteFile(p);
	return (success == 0);
}

int Cmd_RunExecutable(char *cmd)
{
	STARTUPINFO startupInfo;
	PROCESS_INFORMATION procInfo;

	ZeroMemory(&startupInfo, sizeof(startupInfo));
	startupInfo.cb = sizeof(startupInfo);
	ZeroMemory(&procInfo, sizeof(procInfo));

	bool success = CreateProcess(NULL, cmd, NULL, NULL, true, 0, NULL, NULL, &startupInfo, &procInfo);
	if (success)
	{
		unsigned long exitCode = 0;
		WaitForSingleObject(procInfo.hProcess, INFINITE);
		GetExitCodeProcess(procInfo.hProcess, &exitCode);

		CloseHandle(procInfo.hProcess);
		CloseHandle(procInfo.hThread);

		return exitCode;
	}

	return 1;
}

#define CMD_COPY "copy"
#define CMD_RENAME "ren"
#define CMD_DELETE "del"
#define CMD_CD "cd"

int RunCommand(char *cmd)
{
	Msg("\n");
	Msg("Running command: '%s'\n", cmd);
	Msg("-----------------------------------------------------------------\n\n");

	CUtlVector<char *> vec;
	V_SplitString(cmd, " ", vec);

	int vecCount = vec.Count();
	if (V_strnistr(vec[0], CMD_COPY, V_strlen(CMD_COPY)) && vecCount == 3)
		return Cmd_CopyFile(vec[1], vec[2]);
	else if (V_strnistr(vec[0], CMD_RENAME, V_strlen(CMD_RENAME)) && vecCount == 3)
		return Cmd_RenameFile(vec[1], vec[2]);
	else if (V_strnistr(vec[0], CMD_DELETE, V_strlen(CMD_DELETE)) && vecCount == 2)
		return Cmd_DeleteFile(vec[1]);
	else if (V_strnistr(vec[0], CMD_CD, V_strlen(CMD_CD)) && vecCount == 2)
		return Cmd_ChangeDirectory(vec[1]);
	else
		return Cmd_RunExecutable(cmd);

	vec.PurgeAndDeleteElements();
	return 0;
}