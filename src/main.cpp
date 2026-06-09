#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <cstdlib> // Required for system commands
#include <QObject> // Required for custom classes

#include "headers/sysfswriter.h"
#include "headers/datamodel.h"

// --- YOUR NEW BACKEND CLASS ---
class RgbController : public QObject {
    Q_OBJECT
public:
    Q_INVOKABLE void setRgb(const QString &command) {
        system(command.toStdString().c_str());
    }
};
// ------------------------------

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    QObject::connect(&engine, &QQmlApplicationEngine::objectCreationFailed,
                     &app, []() { QCoreApplication::exit(-1); },
                     Qt::QueuedConnection);

    qmlRegisterType<SysfsWriter>("org.bluebottle.SysfsWriter", 1, 0, "SysfsWriter");

    DataModel dataModel;
    engine.rootContext()->setContextProperty("dataModel", &dataModel);

    // --- BIND YOUR NEW CLASS TO QML ---
    RgbController rgbController;
    engine.rootContext()->setContextProperty("rgbController", &rgbController);
    // ----------------------------------

    engine.loadFromModule("PredatorSense", "Main");

    return app.exec();
}

// THIS IS THE MISSING MAGIC LINE:
#include "main.moc"