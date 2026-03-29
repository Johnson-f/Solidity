// SPDX-License-Identifier: Unlicense
// Operators
pragma solidity ^0.8.0;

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
        a --;
        return a;
    }

    function mathExample() external pure returns(uint) {
        uint a;
        a = a + 1; // 1
        a ++; // 2
        a = a * 2; // 4
        a = a ** 2; // 16
        a = a / 2; // 8
        a = a - 1; // 7
        a --; // 6
        return a;
    }
}

// This should go into another file
contract MyContract {
    function eq(uint a, uint b) external pure returns(bool) {
        return a == b;
    }

    function notEq(uint a, uint b) external pure returns(bool) {
        return a != b;
    }

    function gt(uint a, uint b) external pure returns(bool) {
        return a > b;
    }

    function lt(uint a, uint b) external pure returns(bool) {
        return a < b;
    }

    // Example of non-integer comparison
    function checkaddress() external pure returns(bool) {
        address address1 = 0x1aD91ee08f21bE3d;
        address address2 = 0x1aD91ee08f21bE4c;
        return(address1 == address2);
    }
}


// This should go into another file
// Conditionals
contract MyContract {
    function evenOrOdd1(uint x) public pure returns (string memory) {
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

// This should go into another file
// Arrays
contract MyContract {
    uint[] public array1 = [1, 2, 3];
    uint[] public array2;
    uint[10] public array3;
    string[] public array4 = ["apple", "banana", "carrot"]
    string[] public array5;
    string[10] public array6;

    // reading
    function get(uint i) public view returns (uint) {
        return array[i];
    }

    // getting the length
    function length() public view returns (uint) {
        return array.length;
    }

    // adding a new line
    function push(uint i) public {
        array.push(i);
    }

    // remove the last element 
    function pop() public {
        array.pop();
    }

    // delete an array with a specific index
    function remove(uint index) public {
        delete array[index];
    }
}