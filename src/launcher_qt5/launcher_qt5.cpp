#include <QtWidgets/QWidget>
#include <QtWidgets/QtWidgets>

#include "qt5_utils.h"
#include "filesystem.h"
#include "filesystem_tools.h"
#include "tier0/icommandline.h"

QApplication *g_app;
static std::string g_modPath;
static std::string g_currentPath;

class LauncherWindow : public QWidget
{
	Q_OBJECT

public:
	LauncherWindow();

private slots:
	void OKButton();
	void QuitButton();
	void SetModListPath();
	void UpdateModList();

private:
	QGridLayout *layout;
	int row;

	QLabel *listLabel;
	QListWidget *modList;

	QString modListPath;
	QLineEdit *modListPathLine;

	void SetupListWidgets();
	void SetupListPathWidgets();
	void SetupRefreshWidgets();
	void SetupMainButtonWidgets();
};

void LauncherWindow::SetupListWidgets()
{
	listLabel = new QLabel("Select mod:");
	listLabel->setAlignment(Qt::AlignTop);
	layout->addWidget(listLabel, ++row, 0);

	modList = new QListWidget;
	modListPath = QApplication::applicationDirPath();
	layout->addWidget(modList, ++row, 0);

	// Scan executable path for mods
	UpdateModList();
}

void LauncherWindow::SetupListPathWidgets()
{
	QHBoxLayout *modListPathLayout = new QHBoxLayout;

	modListPathLine = new QLineEdit;
	modListPathLine->setReadOnly(true);
	modListPathLine->setText(modListPath);
	modListPathLayout->addWidget(modListPathLine);

	QPushButton *modListPathBrowseBtn = new QPushButton("Browse...");
	connect(modListPathBrowseBtn, SIGNAL(clicked()), this, SLOT(SetModListPath()));
	modListPathLayout->addWidget(modListPathBrowseBtn);

	layout->addLayout(modListPathLayout, ++row, 0);
}

void LauncherWindow::SetupRefreshWidgets()
{
	QHBoxLayout *modListBtnLayout = new QHBoxLayout;
	modListBtnLayout->addSpacing(192);

	QPushButton *refreshModListBtn = new QPushButton("Refresh");
	connect(refreshModListBtn, SIGNAL(clicked()), this, SLOT(UpdateModList()));
	modListBtnLayout->addWidget(refreshModListBtn);

	layout->addLayout(modListBtnLayout, ++row, 0);
}

void LauncherWindow::SetupMainButtonWidgets()
{
	QHBoxLayout *btnLayout = new QHBoxLayout;
	btnLayout->addSpacing(112);

	QPushButton *okBtn = new QPushButton("OK");
	connect(okBtn, SIGNAL(clicked()), this, SLOT(OKButton()));
	btnLayout->addWidget(okBtn);

	QPushButton *quitBtn = new QPushButton("Quit");
	connect(quitBtn, SIGNAL(clicked()), this, SLOT(QuitButton()));
	btnLayout->addWidget(quitBtn);

	layout->addLayout(btnLayout, ++row, 0);
}

LauncherWindow::LauncherWindow()
{
	setWindowTitle("Source Engine Launcher");
	setWindowIcon(QIcon(Qt_GetImagePath("appicon.ico")));

	int basew = 300;
	int baseh = 400;
	setFixedSize(basew, baseh);
	
	layout = new QGridLayout;
	row = 0;

	// mod list
	SetupListWidgets();

	// refresh button
	SetupRefreshWidgets();

	// mod list path
	SetupListPathWidgets();

	QSpacerItem *spacer = new QSpacerItem(0, 8);
	layout->addItem(spacer, ++row, 0);

	// ok and quit buttons
	SetupMainButtonWidgets();

	setLayout(layout);
}

void LauncherWindow::UpdateModList()
{
	modList->clear();

	// Scan the path for any mods
	QDirIterator iter(modListPath, QDir::Dirs | QDir::NoDotAndDotDot);
	while (iter.hasNext())
	{
		iter.next();

		QString mod = iter.fileName();
		QString path = iter.filePath();

		QFile gameInfo(path + "/" + GAMEINFO_FILENAME);
		if (gameInfo.exists())
			modList->addItem(mod);
	}
}

void LauncherWindow::OKButton()
{
	QList<QListWidgetItem *> selections = modList->selectedItems();
	if (selections.size() <= 0)
		return;

	QString modName;
	for (int i = 0; i < selections.size(); i++)
	{
		QString str = selections[i]->text();
		modName = str;
	}

	g_modPath = (modListPath + "/" + modName).toStdString();
	g_currentPath = modListPath.toStdString();
	g_app->exit();
}

void LauncherWindow::QuitButton()
{ g_app->exit(1); }

void LauncherWindow::SetModListPath()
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
	for (int i = 0; i < selections.size(); i++)
	{
		QString str = selections[i];
		modListPath = str;
	}
	modListPathLine->setText(modListPath);

	// Refresh the mod list
	UpdateModList();
}

extern "C" __declspec(dllexport) const char *GetModName() { return g_modPath.c_str(); }

extern "C" __declspec(dllexport) const char *GetCurrentPath() { return g_currentPath.c_str(); }

extern "C" __declspec(dllexport) int OpenLauncherUI(int argc, char *argv[])
{
	g_app = new QApplication(argc, argv);

	CommandLine()->CreateCmdLine(argc, argv);
	if (!FileSystem_Init("", 0, FS_INIT_COMPATIBILITY_MODE))
	{
		QMessageBox::critical(nullptr, "Error!", "Failed to initialize filesystem.");
		return 1;
	}

	Qt_InitStyle(g_app);

	LauncherWindow window;
	window.show();

	return g_app->exec();
}

#include "launcher_qt5.moc"