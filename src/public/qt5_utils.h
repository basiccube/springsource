#pragma once

#include <QtCore/QString>
#include <QtWidgets/QMessageBox>

#define QT_STYLE_PATH		"tools"
#define QT_STYLESHEET_FILE	"valve.qss"

extern QString g_stylePath;

void Qt_InitStylePath(QString &str);
void Qt_LoadStyleSheet(QApplication *app, QWidget *parent = nullptr);
void Qt_InitStyle(QApplication *app, QWidget *parent = nullptr);
QString Qt_GetImagePath(QString str);