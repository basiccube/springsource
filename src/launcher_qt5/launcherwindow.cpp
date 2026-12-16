#include "launcherwindow.h"
#include "launcher.h"
#include "config.h"
#include "qt5_utils.h"

#define LAUNCHER_DEFAULT_WIDTH	900
#define LAUNCHER_DEFAULT_HEIGHT	520

#define LAUNCHER_MIN_WIDTH		400
#define LAUNCHER_MIN_HEIGHT		280

LauncherWindow *g_window;

LauncherWindow::LauncherWindow()
{
	setWindowTitle("Source Engine Launcher");
	setWindowIcon(QIcon(Qt_GetImagePath(LAUNCHER_ICON)));

	resize(LAUNCHER_DEFAULT_WIDTH, LAUNCHER_DEFAULT_HEIGHT);
	setMinimumSize(LAUNCHER_MIN_WIDTH, LAUNCHER_MIN_HEIGHT);

	layout = new QGridLayout;
	row = 0;
	columnCount = 0;

	// refresh button
	SetupRefreshWidgets();

	// mod list
	SetupListWidgets();

	// mod list path
	SetupListPathWidgets();

	QSpacerItem *spacer = new QSpacerItem(0, 8);
	layout->addItem(spacer, ++row, 0);

	// launch and quit buttons
	SetupMainButtonWidgets();

	setLayout(layout);
}

void LauncherWindow::RefreshButton()
{ UpdateList(); }

void LauncherWindow::LaunchButton()
{
	QModelIndex ind = modList->currentIndex();
	int row = ind.row();
	if (row < 0)
		return;

	QModelIndex parent = ind.parent();

	QString modName = listModel->data(listModel->index(row, 2, parent)).toString();
	g_modPath = g_currentPath + "/" + modName;

	WriteLauncherConfig();
	LauncherExit(1);
}

void LauncherWindow::QuitButton()
{ LauncherExit(-1); }