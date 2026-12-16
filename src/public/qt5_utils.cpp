#include "qt5_utils.h"
#include "filesystem.h"

#include <QtCore/QFile>
#include <QtWidgets/QApplication>

QString g_toolsPath;

void Qt_InitStylePath(QString &str)
{
	char stylePath[MAX_PATH];
	g_pFullFileSystem->RelativePathToFullPath(QT_TOOLS_PATH, "PLATFORM", stylePath, sizeof(stylePath));
	str = stylePath;
}

void Qt_LoadStyleSheet(QApplication *app, QWidget *parent)
{
	char stylesheetPath[MAX_PATH];
	Q_snprintf(stylesheetPath, sizeof(stylesheetPath), "%s/%s", QT_TOOLS_PATH, QT_STYLESHEET_FILE);

	char fullPath[MAX_PATH];
	g_pFullFileSystem->RelativePathToFullPath(stylesheetPath, "PLATFORM", fullPath, sizeof(fullPath));

	QString path(fullPath);

	QFile file(path);
	if (!file.open(QFile::ReadOnly))
	{
		QMessageBox::warning(parent, "Error", "Failed to load the style sheet file: " + path);
		return;
	}

	QString fixedPath(g_toolsPath);
	fixedPath.replace("\\", "/");

	// Replace the relative paths as the sheet assumes that it is in a "qss" folder
	QString stylesheet = QString::fromLatin1(file.readAll());
	stylesheet.replace("tools:/", fixedPath + "/");

	app->setStyleSheet(stylesheet);
}

void Qt_InitStyle(QApplication *app, QWidget *parent)
{
	Qt_InitStylePath(g_toolsPath);
	Qt_LoadStyleSheet(app, parent);
}

QString Qt_GetImagePath(QString str)
{ return g_toolsPath + "/images/" + str; }

QString Qt_GetToolsPath(QString str)
{ return g_toolsPath + "/" + str; }