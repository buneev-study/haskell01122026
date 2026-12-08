GHC ?= ghc
GHCFLAGS ?= -Wall -O2
UTILS = Part1Write Part1Read Part2Write Part2Read

.PHONY: all test clean

all: $(UTILS)

%: %.hs Person.hs
	$(GHC) $(GHCFLAGS) --make $< -o $@

test: all
	./run_tests.sh

clean:
	rm -f $(UTILS) *.hi *.o
