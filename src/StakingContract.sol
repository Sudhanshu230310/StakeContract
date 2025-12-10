// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

contract StakingContract { 
    address owner;
    mapping(address => uint) balances;
    mapping(address => uint) lastUpdateTime;
    mapping(address => uint) unClaimedRewards;
    
    constructor(){

    }

    function stake() payable public{
        require(msg.value>0);
        if(!lastUpdateTime[msg.sender]){
            lastUpdateTime[msg.sender]=block.timestamp;
        }
        else{
            uint currentReward = unClaimedRewards[msg.sender];
            uint updateTime = lastUpdateTime[msg.sender];
            uint newReward = (block.timestamp - updateTime) * balances[msg.sender]; // * some multiplyer
            lastUpdateTime[msg.sender]=block.timestamp;
        }
        balances[msg.sender]+=msg.value;
    }

    function unstake(uint _amount) public{
        require(balances[msg.sender]>=_amount);
        uint currentReward = unClaimedRewards[msg.sender];
        uint updateTime = lastUpdateTime[msg.sender];
        uint newReward = (block.timestamp - updateTime) * balances[msg.sender]; // * some multiplyer
        lastUpdateTime[msg.sender]=block.timestamp;
        payable(msg.sender).transfer(_amount);
        balances[msg.sender]-=_amount;
    }

    function getrewards(address _user) public view returns(uint){
        uint currentReward = unClaimedRewards[_user];
        uint updateTime = lastUpdateTime[_user];
        uint newReward = (block.timestamp - updateTime) * balances[_user]; // * some multiplyer
        return currentReward + newReward;
    }

    function claimrewards() public{
        uint currentReward = unClaimedRewards[msg.sender];
        uint updateTime = lastUpdateTime[msg.sender];
        uint newReward = (block.timestamp - updateTime) * balances[msg.sender]; // * some multiplyer

        //mint unClaimedRewards[msg.sender] + newReward orca token in msg.sender account
        unClaimedRewards[msg.sender]=0;
        lastUpdateTime[msg.sender] = block.timestamp;
    }

    function balanceOf(address _user) public view returns(uint){
        return balances[_user];
    }
}
