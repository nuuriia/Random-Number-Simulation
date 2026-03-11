#include <iostream>
#include <fstream>
#include <cmath>

using namespace std;

typedef long double ll;

class bbs {
    ll p, q, M, seed, actual;

    ll gcd(ll a, ll b) {
        if(b == 0) return a;
        return gcd(b, fmod(a,b));
    }

public:
    bbs(ll p, ll q, ll s) {
        this->p = p;
        this->q = q;
        this->seed = s;
        M = p*q;
        actual = s;
    }

    ll getrandom() {
        ll r = fmod(actual*actual, M);
        actual = r;
        return r;
    }

    ll getirandom(int i) {
        ll g = gcd(p, q);
        ll lcm = p*q/g;

        ll exp = 1;
        for(int j = 1; j <= i; ++j) exp = fmod((exp+exp), lcm);

        ll x0 = seed*seed;
        ll r = x0;

        for(int j = 2; j <= exp; ++j) r = fmod((r*x0), M);

        return r;
    }
};

int main() {
    ll p = 87566873 ;
    ll q = 15485143;
    ll s = 193945;
    ll M = p*q;
    bbs b(p, q, s);

    int n = 1000;

    ofstream outputFile("random_numbers.txt");
    if (outputFile.is_open()) {
        for(int i = 0; i < n; ++i) {
            outputFile << b.getrandom()/M<< endl;
        }
        outputFile.close();
        cout << "Los números aleatorios han sido guardados en 'random_numbers.txt'" << endl;
    } else {
        cout << "Error: No se pudo abrir el archivo de salida." << endl;
    }

    return 0;
}