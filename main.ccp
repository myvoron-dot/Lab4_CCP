#include <iostream>
#include <cmath>
#include <limits>

using namespace std;


double PowerInt(double x, int n);
double TriangleP(double a, double h);

bool inputSeconds(int& n);
int calculateMinutes(int n);
void printResult(int minutes);

void task1_Proc47();
void task1_Proc30();
void task2_Integer23();

int main() {
int choice = 0;

do {
    cout << "\n================ МЕНЮ ================" << endl;
    cout << "1. Завдання 1.1 (Proc47: степінь X^n)" << endl;
    cout << "2. Завдання 1.2 (Proc30: периметр трикутника)" << endl;
    cout << "3. Завдання 2   (Integer23: повні хвилини)" << endl;
    cout << "0. Вихід" << endl;
    cout << "Оберіть пункт меню: ";
    cin >> choice;

    if (cin.fail()) {
        cin.clear();
        cin.ignore(numeric_limits<streamsize>::max(), '\n');
        cout << "Помилка: введіть номер пункту меню!" << endl;
        continue;
    }

    switch (choice) {
        case 1:
            task1_Proc47();
            break;
        case 2:
            task1_Proc30();
            break;
        case 3:
            task2_Integer23();
            break;
        case 0:
            cout << "Завершення роботи програми." << endl;
            break;
        default:
            cout << "Невірний вибір. Спробуйте ще раз." << endl;
    }
} while (choice != 0);

return 0;
}


double PowerInt(double x, int n) {
if (n == 0) {
return 1.0;
}
if (n < 0) {
return 1.0 / PowerInt(x, -n);
}
return x * PowerInt(x, n - 1);
}

double TriangleP(double a, double h) {
double b = sqrt((a / 2.0) * (a / 2.0) + h * h);
return a + 2.0 * b;
}

void task1_Proc47() {
double x1, x2, x3;
int n1, n2, n3;

cout << "\n--- Proc47: Обчислення степеня X^n ---" << endl;
cout << "Введіть 1-шу пару (X та ціле n): ";
cin >> x1 >> n1;
cout << "Введіть 2-гу пару (X та ціле n): ";
cin >> x2 >> n2;
cout << "Введіть 3-тю пару (X та ціле n): ";
cin >> x3 >> n3;

if (cin.fail() || (x1 == 0 && n1 < 0) || (x2 == 0 && n2 < 0) || (x3 == 0 && n3 < 0)) {
    cin.clear();
    cin.ignore(numeric_limits<streamsize>::max(), '\n');
    cout << "Помилка: некоректні дані або ділення на нуль!" << endl;
    return;
}

cout << "Результат 1: " << PowerInt(x1, n1) << endl;
cout << "Результат 2: " << PowerInt(x2, n2) << endl;
cout << "Результат 3: " << PowerInt(x3, n3) << endl;
}

void task1_Proc30() {
double a1, h1, a2, h2, a3, h3;

cout << "\n--- Proc30: Периметр рівнобедреного трикутника ---" << endl;
cout << "Введіть основу a та висоту h для 1-го трикутника: ";
cin >> a1 >> h1;
cout << "Введіть основу a та висоту h для 2-го трикутника: ";
cin >> a2 >> h2;
cout << "Введіть основу a та висоту h для 3-го трикутника: ";
cin >> a3 >> h3;

if (cin.fail()
n)" << endl;
  
h1 <= 0
  a2 <= 0  
h2 <= 0
  a3 <= 0  
h3 <= 0) {
    cin.clear();
    cin.ignore(numeric_limits<streamsize>::max(), '\n');
    cout << "Помилка: основа та висота мають бути додатними числами!" << endl;
    return;
}

cout << "Периметр 1-го трикутника: " << TriangleP(a1, h1) << endl;
cout << "Периметр 2-го трикутника: " << TriangleP(a2, h2) << endl;
cout << "Периметр 3-го трикутника: " << TriangleP(a3, h3) << endl;
}

// 1. Функція введення з перевіркою
bool inputSeconds(int& n) {
cout << "\n--- Integer23: Повні хвилини з початку останньої години ---" << endl;
cout << "Введіть кількість секунд N (ціле число, N >= 0): ";
cin >> n;

if (cin.fail() endl;
    cout << "1. Завn < 0) {
    cin.clear();
    cin.ignore(numeric_limits<streamsize>::max(), '\n');
    return false;
}
return true;
}

int calculateMinutes(int n) {
return (n % 3600) / 60;
}

void printResult(int minutes) {
cout << "Кількість повних хвилин з початку останньої години: " << minutes << endl;
}

void task2_Integer23() {
int n = 0;
if (!inputSeconds(n)) {
cout << "Помилка: введено некоректні дані! Розрахунки не виконано." << endl;
return;
}
int minutes = calculateMinutes(n);
printResult(minutes);
}
