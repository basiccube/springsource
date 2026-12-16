#pragma once

#include <QtWidgets/QWidget>
#include <QtWidgets/QtWidgets>

#define LAUNCHER_ICON "appicon.ico"

class LauncherWindow : public QWidget
{
	Q_OBJECT

public:
	LauncherWindow();

	void SetListPath(QString path);
	void UpdateList();

private slots:
	void BrowseListPath();

	void RefreshButton();
	void LaunchButton();
	void QuitButton();

private:
	QGridLayout *layout;
	int row;

	QTreeView *modList;
	QStandardItemModel *listModel;
	int columnCount;

	QLineEdit *listPathLine;
	
	// widget setup
	void SetupListWidgets();
	void SetupListPathWidgets();
	void SetupRefreshWidgets();
	void SetupMainButtonWidgets();

	// mod list
	int AddListColumn(QString &str);
	void AddListRow(QIcon *icon, QString name, QString modName, QString path);
};

extern LauncherWindow *g_window;
