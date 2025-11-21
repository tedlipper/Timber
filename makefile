# --- New Variables for SFML Paths ---
# Adjust these paths to where you extracted the SFML files!
SFML_HOME := C:/SFML/SFML-2.6.1-mingw
SFML_INCLUDE := -I$(SFML_HOME)/include
SFML_LIB_PATH := -L$(SFML_HOME)/lib
# ------------------------------------

SRC_DIR := ./code
OBJ_DIR := .
SRC_FILES := $(wildcard $(SRC_DIR)/*.cpp)
OBJ_FILES := $(patsubst $(SRC_DIR)/%.cpp,$(OBJ_DIR)/%.o,$(SRC_FILES))
# Append the SFML library path to LDFLAGS
LDFLAGS := $(SFML_LIB_PATH) -lsfml-graphics -lsfml-window -lsfml-system -lsfml-audio
# Append the SFML include path to CPPFLAGS
CPPFLAGS := -g -Wall -fpermissive -std=c++17 $(SFML_INCLUDE)
CXXFLAGS :=
TARGET := game.out

$(TARGET): $(OBJ_FILES)
	g++ -o $@ $^ $(LDFLAGS)

$(OBJ_DIR)/%.o: $(SRC_DIR)/%.cpp
	g++ $(CPPFLAGS) $(CXXFLAGS) -c -o $@ $<

run:
	./$(TARGET)

clean:
	rm -f $(TARGET) $(OBJ_FILES)
