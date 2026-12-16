#include "launcherwindow.h"
#include "launcher.h"

void LauncherWindow::SetupListWidgets()
{
	listModel = new QStandardItemModel;

	modList = new QTreeView;
	modList->setModel(listModel);

	layout->addWidget(modList, ++row, 0);

	// setup columns
	QString columns[] = {
		"Icon",
		"Name",
		"Mod Name",
		"Path"
	};

	for (int i = 0; i < ARRAYSIZE(columns); i++)
	{
		QString &col = columns[i];
		int ind = AddListColumn(col);

		if (col == "Icon")
			modList->setColumnWidth(ind, 32);
		else if (col == "Name")
			modList->setColumnWidth(ind, 256);
	}
}

void LauncherWindow::SetupListPathWidgets()
{
	QHBoxLayout *lay = new QHBoxLayout;

	listPathLine = new QLineEdit;
	listPathLine->setReadOnly(true);
	listPathLine->setText(g_currentPath);
	lay->addWidget(listPathLine);

	QPushButton *btn = new QPushButton("Browse...");
	btn->setMinimumWidth(96);

	connect(btn, SIGNAL(clicked()), this, SLOT(BrowseListPath()));
	lay->addWidget(btn);

	layout->addLayout(lay, ++row, 0);
}

void LauncherWindow::SetupRefreshWidgets()
{
	QHBoxLayout *lay = new QHBoxLayout;

	QPushButton *btn = new QPushButton("Refresh");
	btn->setMinimumWidth(96);

	connect(btn, SIGNAL(clicked()), this, SLOT(RefreshButton()));
	lay->addWidget(btn, 0, Qt::AlignRight);

	layout->addLayout(lay, ++row, 0);
}

void LauncherWindow::SetupMainButtonWidgets()
{
	QHBoxLayout *lay = new QHBoxLayout;

	QPushButton *quitBtn = new QPushButton("Quit");
	quitBtn->setFixedWidth(96);

	connect(quitBtn, SIGNAL(clicked()), this, SLOT(QuitButton()));
	lay->addWidget(quitBtn);

	QPushButton *launchBtn = new QPushButton("Launch");
	launchBtn->setFixedWidth(96);

	connect(launchBtn, SIGNAL(clicked()), this, SLOT(LaunchButton()));
	lay->addWidget(launchBtn, 0, Qt::AlignRight);

	layout->addLayout(lay, ++row, 0);
}
