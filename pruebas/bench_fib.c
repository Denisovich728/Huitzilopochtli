#include <stdio.h>
#include <stdint.h>

static int64_t fib(int64_t n) {
    if (n <= 1) return n;
    return fib(n - 1) + fib(n - 2);
}

static int64_t ciclo_pesado(int64_t limite) {
    int64_t i = 0;
    int64_t acc = 1;
    while (i < limite) {
        acc = (acc * 3 + i) % 1000000007;
        i += 1;
    }
    return acc;
}

int main(void) {
    int64_t f = fib(38);
    int64_t c = ciclo_pesado(50000000);
    printf("fib(38) = %lld, ciclo = %lld\n", (long long)f, (long long)c);
    return 0;
}
