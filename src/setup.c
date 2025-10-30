#include <sys/types.h>
#include <sys/wait.h>
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <errno.h>
#include <string.h>
#include "setup.h"

int setup(){
    pid_t child_pid, status;
    child_pid = fork();

    switch(child_pid){
        case -1:
            perror("fork error");
            printf("errno value=%d\n", errno);
            exit(EXIT_FAILURE);
        break;
        
        case 0:
            printf("Setting up server...");
            int error = execlp("docker", "docker", "compose", "up", "-d", NULL);
            if(error==-1){
                perror("execl error");
                printf("errno value=%d\n", errno);
                exit(EXIT_FAILURE);
            }
        break;

        default:
            while ( (child_pid=wait(&status)) > 0 );
        break;            
    }
    return 0;
}