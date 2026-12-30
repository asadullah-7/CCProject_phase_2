#include <stdio.h>

extern int yyparse(void);

int main(void) {
    printf("Phase 2 Parser Skeleton ready! Running yyparse()...\n");
    int res = yyparse();
    if (res == 0) {
        printf("Build & Parse check: SUCCESS!\n");
    }
    return res;
}
