#pragma once

#include <string>
#include <QtWidgets/QApplication>

extern QApplication *g_app;

extern QString g_modPath;
extern QString g_currentPath;

void LauncherExit(int retcode);