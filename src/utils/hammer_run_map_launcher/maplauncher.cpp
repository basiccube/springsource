//==============================================================
// Reimplementation of hammer_run_map_launcher
//==============================================================

#include <tier0/icommandline.h>
#include <tier0/dbg.h>
#include <tier1/strtools.h>
#include "cmd.h"

char *DecodeCommand(const char *str)
{
	int len = V_strlen(str);
	if (len <= 0)
		return nullptr;

	for (int i = 0; i < len; i++)
	{
		if (0xF < (str[i] - 'a'))
			return nullptr;
	}

	len >>= 1;
	char *out = new char[len + 1];

	// vivian; Decompiled code so it looks awful
	for (int i = 0; i < len; i++)
		out[i] = str[i * 2 + 1] * 0x10 - 0x10 | str[i * 2] + 0x9F;

	out[len] = 0;
	return out;
}

int main(int argc, char *argv[])
{
	CommandLine()->CreateCmdLine(argc, argv);
	Msg("hammer_run_map_launcher - %s\n", __DATE__);

	bool waitForKeyPress = false;
	int result = 0;

	int c = CommandLine()->ParmCount();
	for (int i = 1; i < c; i++)
	{
		const char *p = CommandLine()->GetParm(i);
		if (V_stristr(p, "-WaitForKeyPress"))
			waitForKeyPress = true;
		else
		{
			char *cmd = DecodeCommand(p);
			if (!cmd)
			{
				Msg("Can't decode command '%s'!\n", p);
				delete[] cmd;

				result = 1;
				break;
			}

			result = RunCommand(cmd);
			if (result != 0)
			{
				Msg("Command failed: '%s'!\n", cmd);
				delete[] cmd;
				break;
			}

			delete[] cmd;
		}
	}

	if (waitForKeyPress)
	{
		Msg("Finished. Press a key to close.\n");
		getchar();
	}

	return result;
}