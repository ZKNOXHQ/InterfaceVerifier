CORES := $(shell nproc)

install:
	foundryup
	forge install OpenZeppelin/openzeppelin-contracts

test_verifiers:
	forge test -j$(CORES) -vv
