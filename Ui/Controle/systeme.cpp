#include "systeme.h"

systeme::systeme(QObject *parent)
    : QObject{parent}
    , m_carLocked(true)
    , m_Temp(20)
    , m_userName("Anis")
{}

bool systeme::carLocked() const
{
    return m_carLocked;
}

void systeme::setCarLocked(bool carLocked)
{
    if (m_carLocked == carLocked)
        return;
    m_carLocked = carLocked;
    emit carLockedChanged();
}

int systeme::Temp() const
{
    return m_Temp;
}

void systeme::setTemp(int Temp)
{
    if (m_Temp == Temp)
        return;
    m_Temp = Temp;
    emit TempChanged(m_Temp);
}

QString systeme::userName() const
{
    return m_userName;
}

void systeme::setUserName(const QString userName)
{
    if (m_userName == userName)
        return;
    m_userName = userName;
    emit userNameChanged(m_userName);
}
