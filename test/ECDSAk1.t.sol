// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test, console} from "forge-std/Test.sol";
import {ECDSAk1Verifier} from "../src/VerifierECDSAk1.sol";

contract ECDSAk1Test is Test {
    ECDSAk1Verifier ecdsa = new ECDSAk1Verifier();

    function testVerify() public view {
        bytes32 dataBytes = hex"541378a6e14874788370668707e1a0de6cdd4556deb4c95d1508e31f99656bd9";

        uint256 seed = 0xdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeef;
        address addr = vm.addr(seed);
        (uint8 v, bytes32 r, bytes32 s) = vm.sign(seed, dataBytes);
        bytes memory sig = abi.encodePacked(r, s, v);
        bytes memory pubkey = abi.encodePacked(addr);

        uint256 gasStart = gasleft();
        bytes4 ver = ecdsa.verify(pubkey, dataBytes, sig);
        uint256 gasUsed = gasStart - gasleft();
        console.log("Gas used:", gasUsed);
        assertEq(ver, ecdsa.verify.selector);
    }
}
