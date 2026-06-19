#ifdef COMPILE_X86
#include <stdio.h>
#include <stdlib.h>
#endif

//--------------------- !!! TODO: FILL IN YOUR FILE PATH !!! ------------------------------------------
//char read_path[] = "/home/lixintong/lab1lxt/sample/data.in";
//char write_path[] = "/home/lixintong/lab1lxt/sample/data.out";
char read_path[] = "/home/student/lab1/sample/data.in";
char write_path[] = "/home/student/lab1/sample/data.out";
//-----------------------------------------------------------------------------------------------------


#define MAXN 128

int N;

struct CP{
    int x, y;
};

// The given twiddle factor (have multiplied 8192)
struct CP expTable[MAXN]={{8192,0},{8182,-401},{8152,-802},{8103,-1202},{8034,-1598},{7946,-1990},{7839,-2378},{7713,-2759},{7568,-3134},{7405,-3502},{7224,-3861},{7026,-4211},{6811,-4551},{6579,-4879},{6332,-5196},{6069,-5501},{5792,-5792},{5501,-6069},{5196,-6332},{4879,-6579},{4551,-6811},{4211,-7026},{3861,-7224},{3502,-7405},{3134,-7568},{2759,-7713},{2378,-7839},{1990,-7946},{1598,-8034},{1202,-8103},{802,-8152},{401,-8182},{0,-8192},{-401,-8182},{-802,-8152},{-1202,-8103},{-1598,-8034},{-1990,-7946},{-2378,-7839},{-2759,-7713},{-3134,-7568},{-3502,-7405},{-3861,-7224},{-4211,-7026},{-4551,-6811},{-4879,-6579},{-5196,-6332},{-5501,-6069},{-5792,-5792},{-6069,-5501},{-6332,-5196},{-6579,-4879},{-6811,-4551},{-7026,-4211},{-7224,-3861},{-7405,-3502},{-7568,-3134},{-7713,-2759},{-7839,-2378},{-7946,-1990},{-8034,-1598},{-8103,-1202},{-8152,-802},{-8182,-401},{-8192,0},{-8182,401},{-8152,802},{-8103,1202},{-8034,1598},{-7946,1990},{-7839,2378},{-7713,2759},{-7568,3134},{-7405,3502},{-7224,3861},{-7026,4211},{-6811,4551},{-6579,4879},{-6332,5196},{-6069,5501},{-5792,5792},{-5501,6069},{-5196,6332},{-4879,6579},{-4551,6811},{-4211,7026},{-3861,7224},{-3502,7405},{-3134,7568},{-2759,7713},{-2378,7839},{-1990,7946},{-1598,8034},{-1202,8103},{-802,8152},{-401,8182},{0,8192},{401,8182},{802,8152},{1202,8103},{1598,8034},{1990,7946},{2378,7839},{2759,7713},{3134,7568},{3502,7405},{3861,7224},{4211,7026},{4551,6811},{4879,6579},{5196,6332},{5501,6069},{5792,5792},{6069,5501},{6332,5196},{6579,4879},{6811,4551},{7026,4211},{7224,3861},{7405,3502},{7568,3134},{7713,2759},{7839,2378},{7946,1990},{8034,1598},{8103,1202},{8152,802},{8182,401}};

// Function Declaration
void _printf_num(int num);
void _printf_char(char ch);
void data_input();
void data_output();

void dft_transform_impl();

int main(){

    data_input();

    dft_transform_impl();

    data_output();

}

struct CP X[MAXN];
struct CP Y[MAXN];

#define mul(a, b) ((a) * (b))
#define cmul(a, b) {(mul((a).x, (b).x) - mul((a).y, (b).y)) >> 13, (mul((a).y, (b).x) + mul((a).x, (b).y)) >> 13}

void dft_transform_impl() {
    for (int i = 0; i < N; ++i) {
        int j = 0;
        for (int m = N >> 1, c = 0; m != 0; m >>= 1, ++c)
            j |= (0 < (i & m)) << c;
        if (i < j) {
            struct CP t = X[i];
            X[i] = X[j];
            X[j] = t;
        }
    } 
    for (int i = 1, l = 64; i < N; i <<= 1, l >>= 1) {
        for (int k = 0, m = 0; k < i; ++k, m += l) {
            const struct CP w = expTable[m];
            int j = N + k;
            do {
                j -= (i << 1);
                struct CP t = cmul(X[i + j], w);
                X[i + j].x = X[j].x - t.x;
                X[i + j].y = X[j].y - t.y;
                X[j].x += t.x;
                X[j].y += t.y;
            } while (j > k);
        }
    }
}

void data_input(){
    #ifdef COMPILE_X86
        FILE* ifile = fopen(read_path, "r");
        fscanf(ifile, "%d", &N);
        for(int i = 0; i < N; i ++){
            fscanf(ifile, "%d%d", &X[i].x, &X[i].y);
        }
        fclose(ifile);
        

    #else
        __asm__ __volatile__ (
            "li a7, 1024\n\t"
            "li a1, 0\n\t"
            "mv a0, %[path]\n\t"
            "ecall\n\t"
            "mv t3, a0\n\t"
            "li a7, 65\n\t"
            "mv a1, %[Naddr]\n\t"
            "li a2, 1\n\t"
            "ecall\n\t"
            "li a7, 65\n\t"
            "mv a0, t3\n\t"
            "mv a1, %[addr]\n\t"
            "mv a2, %[len]\n\t"
            "ecall\n\t"
            "li a7, 57\n\t"
            "mv a0, t3\n\t"
            "ecall\n\t"
            : 
            : [path]"r"(read_path), [addr]"r"(X), [len]"r"(MAXN*2), [Naddr]"r"(&N)
            : "a0", "a1", "a2", "t3", "a7"
        );

    #endif
}

void data_output(){

    #ifdef COMPILE_X86

        FILE* ofile = fopen(write_path, "w");
        for(int i = 0; i < N; i ++){
            fprintf(ofile, "%d %d\n", X[i].x, X[i].y);
        }
        fclose(ofile);

    #else
        __asm__ __volatile__ (
            "li a7, 1024\n\t"
            "li a1, 1\n\t"
            "mv a0, %[path]\n\t"
            "ecall\n\t"
            "mv t3, a0\n\t"

            "mv t2, %[addr]\n\t"
            "addi t4, zero, 0\n\t"
        "OUTPUT_ONE_LINE: \n\t"
            "mv a0, t3\n\t"
            "mv a1, t2\n\t"
            "li a2, 2\n\t"
            "li a7, 66\n\t"
            "ecall\n\t"

            "addi t2, t2, 8\n\t"
            "addi t4, t4, 1\n\t"
            "blt t4, %[len], OUTPUT_ONE_LINE\n\t"

            "li a7, 57\n\t"
            "mv a0, t3\n\t"
            "ecall\n\t"
            : 
            : [path]"r"(write_path), [addr]"r"(X), [len]"r"(N)
            : "a0", "a1", "a2", "t3", "a7"
        );
    #endif
}

// you can use this function to print a number for debugging
void _printf_num(int num) {
    // DO NOT MODIFY THIS!!!
#ifdef COMPILE_X86
    printf("%d", num);
#else
    __asm__ __volatile__ (
        "li a7, 1\n\t"
        "mv a0, %[print_num]\n\t"
        "ecall \n\t"
        : /* no output*/
        : [print_num]"r"(num)
        : "a0", "a7"
    );
#endif
}

// you can use this function to print a char for debugging
void _printf_char(char ch) {
    // DO NOT MODIFY THIS!!!
#ifdef COMPILE_X86
    printf("%c", ch);
#else
    __asm__ __volatile__ (
        "li a7, 11\n\t"
        "mv a0, %[print_num]\n\t"
        "ecall \n\t"
        : /* no output*/
        : [print_num]"r"(ch)
        : "a0", "a7"
    );
#endif
}

