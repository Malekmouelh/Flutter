#include "aalarm.h"
#include "ui_aalarm.h"

Aalarm::Aalarm(QWidget *parent) :
    QDialog(parent),
    ui(new Ui::Aalarm)
{
    ui->setupUi(this);
}

Aalarm::~Aalarm()
{
    delete ui;
}
