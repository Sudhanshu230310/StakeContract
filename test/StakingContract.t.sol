// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "forge-std/Test.sol";

import "src/StakingContract.sol";

contract StakingContractTest is Test {
    StakingContract c;

    function setUp() public {
        c = new StakingContract();
    }

    function testStake() public{
        c.stake{value:200}();
        assertEq(c.balanceOf(address(this)), 200,"ok");
    }

    function testUnStake() public{
        c.stake{value:200}();
        c.unstake(100);
        assertEq(c.balanceOf(address(this)), 100,"ok");
    }

    function testFailUnStake() public{
        c.stake{value:200}();
        c.unstake(300);
    }

    
}
