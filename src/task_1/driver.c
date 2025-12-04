// src/driver.c
#include <stdio.h>

extern int asm_main(void);   // assemblerda tanımlı fonksiyon

int main(void) {
    int result = asm_main();
    printf("asm_main returned: %d\n", result);
    return 0;
}
