#ifndef SYSTEME_H
#define SYSTEME_H

#include <QObject>

class systeme : public QObject
{
    Q_OBJECT
    Q_PROPERTY(bool carLocked READ carLocked WRITE setCarLocked NOTIFY carLockedChanged FINAL)
    Q_PROPERTY(int Temp READ Temp WRITE setTemp NOTIFY TempChanged FINAL)
    Q_PROPERTY(QString userName READ userName WRITE setUserName NOTIFY userNameChanged FINAL)
public:
    explicit systeme(QObject *parent = nullptr);

    bool carLocked() const;
    int Temp() const;
    QString userName() const;
public slots:

    void setCarLocked(bool CarLocked);
    void setTemp(int Temp);
    void setUserName(const QString userName);

signals:
    void carLockedChanged( );
    void TempChanged(int Temp);
    void userNameChanged(QString userName);

private:
    bool m_carLocked;
    int m_Temp;
    QString m_userName;
};

#endif // SYSTEME_H
