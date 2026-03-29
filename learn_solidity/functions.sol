// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.0;

contract MyContract {
    // state function
    string name = "Example 1";

    // Types of functions
    // Write and read functions 
    function setName(string memory _name) public {
        name = _name;
    }

    // Read functions 
    function getName() public view returns(string memory) {
        return name;
    }

    function resetName() internal {
        name = "Example 1";
    }
}

// This goes into another file
// Types of functions
contract MyContract {
    uint public count;

    // Can be called outside of the smart contract
    // Can be called by another function
    function increment1() public {
        count = count + 1;
    }


    function increment2() public {
        increment1();
    }

    // Cannot be called outside of the smart contract
    // Can be called by another function in the smart contract
    function increment3() private {
        count = count + 1;
    }

    function increment4() public {
        increment3();
    }

    // Can be only called outside of the smart contract
    function increment5() external {
        count = count + 1;
    }

    // can be only called inside of the smart contract in of another function 
    function increment6() internal {
        count = count + 1;
    }

    function increment7() public {
        increment6();
    }
}

// This should go into another file 
// Modifiers
contract MyContract {
    string public name = "Example 5";
    uint public balance;

    // View means the smart contract doesn't not modify the state of the blockchain 
    // but it can read the state variable value name
    function getName() public view returns(string memory) {
        return name;
    }

    // Pure means the smart contract can not read and modify the state 
    function add(uint a, uint b) public pure returns(uint) {
        return a +b;
    }

    // Payable functions are allowed to recieve crypto 
    function pay() public payable {
        balance = msg.value;
    }
}

// This should go into another file
// Custom Modifiers 
// This can apply to functions
contract MyContract {
    address private owner;
    string public name = "";


    modifier onlyOwner {
        require(msg.sender == owner, 'caller must be owner');
        _;
    }

    function setName(string memory _name) onlyOwner public {
        name = _name;
    }
}

// This should go into another file
// Constructor function
contract MyContract {
    string public name;

    // This function is only running once when the smart contract is being put
    // on the blockchain
    // It can only be called once
    constructor(string memory _name) {
        name = _name;
    }
}
