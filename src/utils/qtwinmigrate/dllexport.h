#pragma once

#if !defined(QT_QTWINMIGRATE_EXPORT)
	#define QT_QTWINMIGRATE_EXPORT __declspec(dllimport)
#else
	#undef QT_QTWINMIGRATE_EXPORT
	#define QT_QTWINMIGRATE_EXPORT __declspec(dllexport)
#endif