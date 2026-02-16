//
//  main.c
//  HelloToolchain
//

#include <stdio.h>

// EXPECTED OUTPUT:
// Compiler: LLVM/Clang
// Version: 21.1.8 (<- or whatever version of LLVM you installed with brew)
// Full String: Homebrew Clang 21.1.8
// Hello, World!
// Program ended with exit code: 0

int main(int argc, const char * argv[]) {
#ifdef __clang__
    printf("Compiler: LLVM/Clang\n");
    printf("Version: %d.%d.%d\n", __clang_major__, __clang_minor__, __clang_patchlevel__);
    printf("Full String: %s\n", __VERSION__);
#elif defined(__GNUC__)
    printf("Compiler: GCC\n");
    printf("Version: %s\n", __VERSION__);
#else
    printf("Unknown Compiler\n");
#endif

    printf("Hello, World!\n");
    
    return 0;
}
