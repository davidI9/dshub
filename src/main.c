#include "setup.h"

int main(){

    if(setup()!=0){
        printf("Error while setting up docker containers.");
    }
    
}