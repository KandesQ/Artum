cmake_minimum_required(VERSION 3.16)

project(Artum VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick )

qt_standard_project_setup(REQUIRES 6.10)

qt_add_executable(appArtum
    main.cpp
)

qt_add_qml_module(appArtum
    URI Artum
    QML_FILES
    Main.qml
    common-components/Header.qml
    RESOURCES
        assets/icons/Header/create-picture.svg
        assets/fonts/NotoSans-Bold.ttf assets/fonts/NotoSans-Light.ttf assets/fonts/NotoSans-Medium.ttf assets/fonts/NotoSans-Regular.ttf assets/fonts/NotoSans-SemiBold.ttf
        assets/fonts/NotoSans-Bold.ttf assets/fonts/NotoSans-Light.ttf assets/fonts/NotoSans-Medium.ttf assets/fonts/NotoSans-Regular.ttf assets/fonts/NotoSans-SemiBold.ttf assets/icons/Header/chevron-down.svg assets/icons/Header/create-picture.svg
        assets/fonts/NotoSans-Bold.ttf assets/fonts/NotoSans-Light.ttf assets/fonts/NotoSans-Medium.ttf assets/fonts/NotoSans-Regular.ttf assets/fonts/NotoSans-SemiBold.ttf assets/icons/Header/chevron-down.svg assets/icons/Header/create-picture.svg assets/icons/Header/square-pen.svg
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appArtum PROPERTIES
    #    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appArtum
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appArtum
    PRIVATE Qt6::Quick
)

install(TARGETS appArtum
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
