#include <QGuiApplication>
#include <QQmlApplicationEngine>

#include <QFont>
#include <QFontDatabase>


int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    // App font
    QFontDatabase::addApplicationFont(":/qt/qml/Artum/assets/fonts/NotoSans-Light.ttf");
    QFontDatabase::addApplicationFont(":/qt/qml/Artum/assets/fonts/NotoSans-Medium.ttf");
    QFontDatabase::addApplicationFont(":/qt/qml/Artum/assets/fonts/NotoSans-SemiBold.ttf");
    QFontDatabase::addApplicationFont(":/qt/qml/Artum/assets/fonts/NotoSans-Bold.ttf");

    // Setting up default app font
    int defaultFontId = QFontDatabase::addApplicationFont(":/qt/qml/Artum/assets/fonts/NotoSans-Regular.ttf");

    QString defaultFontFamily = QFontDatabase::applicationFontFamilies(defaultFontId).at(0);

    QFont defaultFont(defaultFontFamily);
    defaultFont.setWeight(QFont::Normal);

    app.setFont(defaultFont);


    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("Artum", "Main");

    return QGuiApplication::exec();
}
