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
        if (i <= 6) {
            scanf("%c", &c);
        } else if (i == 51) {
            scanf("%c", &c);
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

