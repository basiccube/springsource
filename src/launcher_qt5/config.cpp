#include "config.h"
#include "launcher.h"
#include "launcherwindow.h"
#include "qt5_utils.h"
#include <toml11/toml.hpp>

#define LAUNCHER_CONFIG_PATH QT_CONFIG_PATH "/" LAUNCHER_QT_CONFIG

void ReadLauncherConfig()
{
	QString path = Qt_GetToolsPath(LAUNCHER_CONFIG_PATH);
	if (!QFileInfo::exists(path))
		return;

	try
	{
		toml::value conf = toml::parse(path.toUtf8().data());
		if (conf.contains("mod_path"))
		{
			g_currentPath = conf["mod_path"].as_string().c_str();
			g_window->SetListPath(g_currentPath);
		}
	}
	catch (std::exception ex)
	{
		QString msg;
		msg.sprintf("Failed to parse launcher config file:\n%s\n\n%s", ex.what(), path.toUtf8().data());

		QMessageBox::warning(g_window, "Warning", msg);
	}
}

void WriteLauncherConfig()
{
	toml::value conf{};
	conf["mod_path"] = g_currentPath.toUtf8().constData();

	QString str(toml::format(conf).c_str());

	QString dirPath = Qt_GetToolsPath(QT_CONFIG_PATH);
	if (!QDir(dirPath).exists())
	{
		if (!QDir().mkdir(dirPath))
		{
			QString msg;
			msg.sprintf("Failed to create directory:\n%s", dirPath.toUtf8().data());

			QMessageBox::critical(g_window, "Error!", msg);
			return;
		}
	}

	QString path = Qt_GetToolsPath(LAUNCHER_CONFIG_PATH);
	path.replace("\\", "/");

	QFile file(path);
	if (!file.open(QFile::WriteOnly | QFile::Text))
	{
		QString msg;
		msg.sprintf("Failed to open file for writing:\n%s\n\n%s", file.errorString().toUtf8().data(), path.toUtf8().data());

		QMessageBox::critical(g_window, "Error!", msg);
		return;
	}

	QByteArray arr = str.toUtf8();
	file.write(arr);

	file.close();
}
