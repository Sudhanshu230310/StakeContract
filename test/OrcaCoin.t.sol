// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "forge-std/Test.sol";

import "src/OrcaCoin.sol";

contract OrcaCoinTest is Test {
    OrcaCoin c;

    function setUp() public {
        c = new OrcaCoin(address(this));
    }

    function testInitialSupply() public {
        assertEq(c.totalSupply(),0,"ok");
    }

    function testFailMint() public{
        vm.startPrank(0x1Af8Ef9A63F9d7cd3E3650223D83CeF9Ed4eda9B);
        c.mint(0x1Af8Ef9A63F9d7cd3E3650223D83CeF9Ed4eda9B, 10);
    }

    function testMint() public{
        c.mint(0x1Af8Ef9A63F9d7cd3E3650223D83CeF9Ed4eda9B, 10);
        assertEq(c.balanceOf(0x1Af8Ef9A63F9d7cd3E3650223D83CeF9Ed4eda9B),10,"ok");
    }

    function testChangeStakingAddress() public{
        c.changestakingContract(0x1Af8Ef9A63F9d7cd3E3650223D83CeF9Ed4eda9B);
        vm.startPrank(0x1Af8Ef9A63F9d7cd3E3650223D83CeF9Ed4eda9B);
        c.mint(0x1Af8Ef9A63F9d7cd3E3650223D83CeF9Ed4eda9B, 10);
        assertEq(c.balanceOf(0x1Af8Ef9A63F9d7cd3E3650223D83CeF9Ed4eda9B),10,"ok");
    }
}
