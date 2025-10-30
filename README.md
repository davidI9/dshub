# Multiprocess hub for setting up some of my proyects.
These repo may be cloned and modified to automate process.

!DISCLAIMER: this is a learning proyect, some aproaches may be redundant, unefficient and awful, still im just trying to learn some tools and keeping up the ones I learn in the career.

# Commands

I've currently defined 4 main commands:

    make: just compiles the project and create de build directory
    make run: set up the docker containers for the nextcloud module and pull the images if needed. It uses postgres, in the future this command will be modified as id like to add extra modules
    make clean: deletes the build directory and the object files
    make stop: stop nexctloud module's docker containers

BTW, you must create an .env file defining the environment variables used on the compose file.

Have fun!