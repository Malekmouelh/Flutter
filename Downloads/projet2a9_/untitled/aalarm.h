#ifndef AALARM_H
#define AALARM_H

#include <QDialog>

namespace Ui {
class Aalarm;
}

class Aalarm : public QDialog
{
    Q_OBJECT

public:
    explicit Aalarm(QWidget *parent = nullptr);
    ~Aalarm();

private:
    Ui::Aalarm *ui;
};

#endif // AALARM_H
