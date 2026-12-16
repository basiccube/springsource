#include "launcherwindow.h"
#include "launcher.h"
#include <filesystem.h>
#include <tier1/keyvalues.h>

int LauncherWindow::AddListColumn(QString &str)
{
	int ind = columnCount;
	columnCount++;

	listModel->setHorizontalHeaderItem(ind, new QStandardItem(str));
	return ind;
}

void LauncherWindow::AddListRow(QIcon *icon, QString name, QString modName, QString path)
{
	QList<QStandardItem *> listRow;

	QStandardItem *itemIcon = new QStandardItem();
	if (icon != nullptr)
		itemIcon->setIcon(*icon);

	QStandardItem *itemName = new QStandardItem(name);
	QStandardItem *itemModName = new QStandardItem(modName);
	QStandardItem *itemPath = new QStandardItem(path);

	listRow << itemIcon << itemName << itemModName << itemPath;
	listModel->appendRow(listRow);
}

void LauncherWindow::SetListPath(QString path)
{
	g_currentPath = path;
	listPathLine->setText(path);

	// Refresh the mod list
	UpdateList();
}

void LauncherWindow::UpdateList()
{
	listModel->removeRows(0, listModel->rowCount());

	// Scan the path for any mods
	QDirIterator iter(g_currentPath, QDir::Dirs | QDir::NoDotAndDotDot);
	while (iter.hasNext())
	{
		iter.next();

		QString mod = iter.fileName();
		QString path = iter.filePath();
		Msg("Mod: %s\nPath: %s\n", mod.toUtf8().constData(), path.toUtf8().constData());

		QString gameinfoPath(path + "/" + GAMEINFO_FILENAME);
		if (QFileInfo::exists(gameinfoPath) && !path.contains("_dlc", Qt::CaseInsensitive))
		{
			QString name = mod;

			KeyValues *gameinfo = new KeyValues("GameInfo");
			if (gameinfo->LoadFromFile(g_pFullFileSystem, gameinfoPath.toUtf8().data()))
				name = gameinfo->GetString("game", mod.toUtf8().data());
			gameinfo->deleteThis();

			QString iconPath(path + "/resource/game-icon.bmp");
			//if (!QFileInfo::exists(iconPath))
				//iconPath = path + "/resource/game.ico";

			QIcon *icon = nullptr;
			if (QFileInfo::exists(iconPath))
				icon = new QIcon(iconPath);

			AddListRow(icon, name, mod, path);
		}
	}
}

void LauncherWindow::BrowseListPath()
{
	QFileDialog dlg(this);

	dlg.setFileMode(QFileDialog::Directory);
	dlg.setViewMode(QFileDialog::List);

	dlg.setOption(QFileDialog::DontUseNativeDialog);
	dlg.setOption(QFileDialog::ShowDirsOnly);

	QStringList selections;
	if (dlg.exec())
		selections = dlg.selectedFiles();

	// There will only be one selection here but whatever
	QString path;
	for (int i = 0; i < selections.size(); i++)
	{
		QString str = selections[i];
		path = str;
	}

	if (!path.isNull() && !path.isEmpty())
		SetListPath(path);
}
