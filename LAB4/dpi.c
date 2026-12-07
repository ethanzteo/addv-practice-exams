#include <stdio.h>

#ifdef __cplusplus
extern "C" {
#endif

// Reference model used by the scoreboard (imported through DPI-C)
int add(int a, int b) {
    return a + b;
}

#ifdef __cplusplus
}
#endif
