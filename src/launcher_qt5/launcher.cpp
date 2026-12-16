#include <QtWidgets/QWidget>
#include <QtWidgets/QtWidgets>

#include "launcher.h"
#include "launcherwindow.h"
#include "config.h"
#include "qt5_utils.h"
#include "filesystem_tools.h"
#include "tier0/icommandline.h"

QApplication *g_app;

QString g_modPath;
QString g_currentPath;

void LauncherExit(int retcode)
{
	FileSystem_Term();
	g_window->hide();
	g_app->exit(retcode);
}

#define LAUNCHER_EXPORT extern "C" __declspec(dllexport)

LAUNCHER_EXPORT const char *GetModName() { return g_modPath.toUtf8().constData(); }
LAUNCHER_EXPORT const char *GetCurrentPath() { return g_currentPath.toUtf8().constData(); }

LAUNCHER_EXPORT int OpenLauncherUI(int argc, char *argv[])
{
	g_app = new QApplication(argc, argv);

	CommandLine()->CreateCmdLine(argc, argv);
	if (!FileSystem_Init("", 0, FS_INIT_COMPATIBILITY_MODE))
	{
		QMessageBox::critical(nullptr, "Error!", "Failed to initialize filesystem.");
		return 1;
	}

	Qt_InitStyle(g_app);

	g_modPath = "";
	g_currentPath = QApplication::applicationDirPath();

	g_window = new LauncherWindow();
	ReadLauncherConfig();

	g_window->show();
	return g_app->exec();
}