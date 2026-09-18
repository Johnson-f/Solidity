// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.0;

// Declare state variables
contract MyContract {
    // A state variable
    string public myString = "My string";
}

// Types 
contract MyContract {
    string public myString = "My string";
    bool public boolean1 = true;
    uint public myUint = 1;
    int public myInt = 1;
    address public myAddress = 0x0000000000000000000000000000000000000000;
}

// Functions
contract MyContract {
    string name = "Example 1";

    // Write function - when i write information to the blockchain i pay a gas fee 
    function setName(string memory _name) public {
        name = _name;
    }

    // Read function - completely free 
    function getName() public view returns(string memory) {
        return name;
    }

    function resetName() public {
        name = "Example 1";
    }
}

// Visibility 
contract MyContract {
    // No visibility 
    string name1 = "Name 1";
    // Private visibility - only accessible within the contract
    string private name2 = "Name 2";
    // Internal visibility and can be inherited by derived contracts
    string internal name3 = "Name 3";
    // Public visibility - accessible from anywhere
    string public name4 = "Name 4";
}

// Functions extended 
contract MyContract {
    uint public count;

    // Public function - can be called from anywhere 
    function increment1() public {
        count = count + 1;
    }

    // Public function - can be called from anywhere
    function increment2() public {
        increment1();
    }

    // Private function - only accessible within the contract
    function increment3() private {
        count = count + 1;
    }

    function increment4() public {
        increment3();
    }

    // External function - can be called from outside the contract
    function  increment5() external {
        count = count + 1;
    }

    // Internal function - only accessible within the contract
    function increment6() internal {
        count = count + 1;
    }

    function increment7() public {
        increment6();
    }
}

// Modifiers 
contract MyContract {
    string public name = "Example 5";
    uint public balance;

    // View means the function does not modify state but can read the state 
    function getName() public view returns(string memory) {
        return name;
    }

    // Pure means the function does not modify state and does not read the state
    function add(uint a, uint b) public pure returns(uint) {
        return a + b;
    }

    // Payable means the function can receive ether
    function pay() public payable {
        balance = msg.value;
    }
}

// Modifiers extended - custom modifiers 
contract MyContract {
    address private owner;
    string public name = "";

    // Restricted to the owner
    modifier onlyOwner {
        require(msg.sender == owner, 'caller must be owner');
        _;
    }

    function setName(string memory _name) onlyOwner public {
        name = _name;
    }
}

// Functions extended - Constructor function
contract MyContract {
    string public name;

    // Can only be called once, when the contract is created
    constructor(string memory _name) {
        name = _name;
    }
}

// Global variables 
contract MyContract {
    address public contractAddress;
    address public payer;
    address public origin;
    uint public amount;

    constructor() {
        contractAddress = address(this);
    }

    function pay() public payable {
        payer = msg.sender;
        origin = tx.origin;
        amount = msg.value;
    }

    function getBlockInfo() public view returns(uint, uint, uint) {
        return(
            block.number,
            block.timestamp,
            block.chainid
        );
    }
}

// Operators 
contract MyContract {
    function add(uint a, uint b) external pure returns(uint) {
        return a + b;
    }

    function sub(uint a, uint b) external pure returns(uint) {
        return a - b;
    }

    function mul(uint a, uint b) external pure returns(uint) {
        return a * b;
    }

    function div(uint a, uint b) external pure returns(uint) {
        return a / b;
    }

    function exp(uint a, uint b) external pure returns(uint) {
        return a ** b;
    }

    function mod(uint a, uint b) external pure returns(uint) {
        return a % b;
    }

    function increment(uint a) external pure returns(uint) {
        a++;
        return a;
    }

    function decrement(uint a) external pure returns(uint) {
        a--;
        return a;
    }

    function mathExample() external pure returns(uint) {
        uint a;
        a = a + 1; // 1
        a++; // 2
        a = a * 2; // 4
        a = a ** 2; // 16
        a = a / 2; // 8
        a = a - 1; // 7
        a--; // 6
        return a;
    }

    // Logical operators 
    function and(bool a, bool b) external pure returns(bool) {
        return a && b;
    }

    function or(bool a, bool b) external pure returns(bool) {
        return a || b;
    }

    function not(bool a) external pure returns(bool) {
        return !a;
    }

    function comparisonExample() external pure returns(bool) {
        return (1 + 1 == 2) && (2 + 2 == 4);
    }

    // Conditionals 
    function evenOrOdd(uint x) public pure returns (string memory) {
        if (x % 2 == 0) {
            return "even";
        } else {
            return "odd";
        }
    }

    function evenOrOdd2(uint x) public pure returns (string memory) {
        if (x % 2 == 0) {
            return "even";
        }
        
        return "odd";
    }

    function evenOrOdd3(uint x) public pure returns (string memory) {
        return x % 2 == 0 ? "even" : "odd";
    }
}

// Arrays - sorted list of information 
contract MyContract {
    uint[] public array1 = [1, 2, 3];
    uint[] public array2;
    uint[10] public array3;
    string[] public array4 = ["apple", "banana", "cherry"];
    string[] public array5;
    string[10] public array6;

    
}