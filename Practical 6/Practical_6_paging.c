#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

int main(void) {
    printf("Process PID: %d\nPress ENTER to allocate virtual memory...", getpid());
    getchar();
    size_t size = 100 * 1024 * 1024;
    char *buffer = malloc(size);
    if (buffer == NULL) { perror("Memory allocation failed"); return 1; }
    printf("[MALLOC COMPLETE] Allocated 100MB virtual memory.\nPress ENTER to touch it...");
    getchar();
    memset(buffer, 'A', size);
    printf("[TOUCH COMPLETE] Written to 100MB.\nPress ENTER to exit...");
    getchar();
    free(buffer);
    return 0;
}
