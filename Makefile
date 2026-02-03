CXX=g++

CXXFLAGS= -std=c++17 -Wall -g

BINARIES=lab03Test

all: ${BINARIES}

tests: ${BINARIES}
	./lab03Test

lts00: lab03Test
	- valgrind -q --leak-check=full ./lab03Test

leaktests: lts00

clean:
	/bin/rm -f *.o ${BINARIES}

lab03Test: lab03Test.o tddFuncs.o WordCount.o
	${CXX} $^ -o $@

WordCount.o: WordCount.cpp WordCount.h
	${CXX} ${CXXFLAGS} -c WordCount.cpp

lab03Test.o: lab03Test.cpp WordCount.h tddFuncs.h
	${CXX} ${CXXFLAGS} -c lab03Test.cpp

tddFuncs.o: tddFuncs.cpp tddFuncs.h 
	${CXX} ${CXXFLAGS} -c tddFuncs.cpp