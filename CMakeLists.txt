cmake_minimum_required(VERSION 3.16)

project(TabletScreen VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Charts)

qt_standard_project_setup(REQUIRES 6.8)
qt_add_resources(APP_RESOURCES resources.qrc)
qt_add_executable(appTabletScreen
    main.cpp
    ${APP_RESOURCES}
)

qt_add_qml_module(appTabletScreen
    URI TabletScreen
    VERSION 1.0
    QML_FILES

        QML_FILES
        QML_FILES
        QML_FILES
        QML_FILES
        RESOURCES resources.qrc
        RESOURCES icons/blood.png icons/disinfection.png icons/firstTabIcon.png icons/fluid.png icons/fluidbypass.png icons/functions.png icons/history.png icons/patient.png icons/secondTabIcon.png icons/thirdTabIcon.png icons/ultrafilteration.png
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appTabletScreen PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appTabletScreen
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appTabletScreen
    PRIVATE Qt6::Quick Qt6::Charts
)

include(GNUInstallDirs)
install(TARGETS appTabletScreen
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
