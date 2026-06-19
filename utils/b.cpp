#include <fstream>

std::ofstream fout("b.S");

int reverse(int x) {
    int res = 0;
    for (int i = 0; i < 7; ++i) {
        res <<= 1;
        res |= x & 1;
        x >>= 1;
    }
    return res;
}

int main() {
    for (int i = 0; i < 128; ++i) {
        if (reverse(i) <= i) continue;
        fout << "lw      t1, " << (i << 3) << "(s11)" << '\n';
        fout << "lw      t2, " << ((i << 3) + 4) << "(s11)" << '\n';
        fout << "lw      t3, " << (reverse(i) << 3) << "(s11)" << '\n';
        fout << "lw      t4, " << ((reverse(i) << 3) + 4) << "(s11)" << '\n';
        fout << "sw      t1, " << (reverse(i) << 3) << "(s11)" << '\n';
        fout << "sw      t2, " << ((reverse(i) << 3) + 4) << "(s11)" << '\n';
        fout << "sw      t3, " << (i << 3) << "(s11)" << '\n';
        fout << "sw      t4, " << ((i << 3) + 4) << "(s11)" << '\n';
    }   
    return 0;
}