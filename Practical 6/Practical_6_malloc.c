#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <malloc.h>

int main(void) {
    mallopt(M_MMAP_THRESHOLD, 128 * 1024);
    printf("PID: %d\n", getpid());
    void *small_ptr = malloc(10 * 1024);
    if (small_ptr == NULL) { perror("Small allocation failed"); return 1; }
    printf("Small (10 KB) address: %p (heap/brk)\n", small_ptr);
    void *large_ptr = malloc(500 * 1024);
    if (large_ptr == NULL) { perror("Large allocation failed"); free(small_ptr); return 1; }
    printf("Large (500 KB) address: %p (mmap)\n", large_ptr);
    free(small_ptr);
    free(large_ptr);
    return 0;
}
