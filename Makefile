# Makefile pour compiler Bienvenue

CXX = g++
CXXFLAGS = -Wall -std=c++11
TARGET = bienvenue
OBJS = bienvenue.o fonction-bienvenue.o

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CXX) -o $(TARGET) $(OBJS)

bienvenue.o: bienvenue.cpp fonction-bienvenue.h
	$(CXX) $(CXXFLAGS) -c bienvenue.cpp

fonction-bienvenue.o: fonction-bienvenue.cpp fonction-bienvenue.h
	$(CXX) $(CXXFLAGS) -c fonction-bienvenue.cpp

rebuild: clean all

clean:
	rm -f $(TARGET) *.o
