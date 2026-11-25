# The 100 Lockers Problem - Combinatorics Puzzle

The slide show is available [here](./slide_show.pdf).
<details class="code">
    <summary> Source code for the program shown in the video </summary>

```c
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>

void print_servers(char * arr) {
    int sum = 0;
    for (int i = 0; i < 100; i++) {
        sum += arr[i];
        printf("%d", arr[i]);
    }
    printf(" = sum: %d\n", sum);
}

int main(void) {
    char * servers = calloc(100, sizeof(char));
    char c;

    print_servers(servers);

    for (int i = 1; i <= 100; i++) {
        for (int j = 0; j < 100; j++) {
            if ((j+1) % i == 0) {
                servers[j] = !servers[j];
            }
        }
        print_servers(servers);
    }

    for (int i = 0; i < 100; i++) {
        if (servers[i]) 
            printf("%d ", i+1);
    }
    printf("\n");

    return 0;
}
```
</details>

<iframe id="blog-source" src="https://www.youtube.com/embed/44x2Y-buH1E" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>

