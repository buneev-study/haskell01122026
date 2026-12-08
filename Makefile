GHC ?= ghc
GHCFLAGS ?= -Wall -O2
UTILS = Part1Write

.PHONY: all test clean

all: $(UTILS)

%: %.hs Person.hs
	$(GHC) $(GHCFLAGS) --make $< -o $@

clean:
	rm -f $(UTILS) *.hi *.o
