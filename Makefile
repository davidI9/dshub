CC = gcc
CFLAGS = -Wall -Wextra -g
BUILD_DIR = build
EXEC_NAME = setup
SOURCES = src/main.c src/setup.c
OBJECTS = $(SOURCES:.c=.o)


all: $(BUILD_DIR)/$(EXEC_NAME)
	@echo "Succesfully compiled. Executable: ./build/$(EXEC_NAME)"

$(BUILD_DIR)/$(EXEC_NAME): $(OBJECTS) | $(BUILD_DIR)
	@echo "Linking $^ in the build/ directory..."
	$(CC) $(CFLAGS) $^ -o $@
	@echo "Compiling..."

$(BUILD_DIR):
	mkdir -p $(BUILD_DIR)

%.o: %.c src/setup.h
	$(CC) $(CFLAGS) -c $< -o $@

run: $(BUILD_DIR)/$(EXEC_NAME)
	@echo "Executing $(EXEC_NAME)"
	./$(BUILD_DIR)/$(EXEC_NAME)

clean:
	@echo "Cleaning objects and build directory"
	rm -f $(OBJECTS)
	rm -rf $(BUILD_DIR)

stop:
	@echo "Stoping containers..."
	@echo "WARNING ESTO DEBE DE CONVERTIRSE EN UN PROGRAMA DE C"
	sudo docker stop postgres-db && sudo docker stop nextcloud-app
	

ayudita:
	@echo "ayudita de comandos:\n\t- make: compila en el directorio build\n\t- make run: ejecuta el programa y levanta las imagenes de docker\n\t- make clean: limpia y elimina los ficheros objetos y el directorio build\n\t- make stop: para los contenedores de docker"

.PHONY: all run clean ayudita stop