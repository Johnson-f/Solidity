// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.0;

// This is a key value pair that works like an hash table in other programming language
contract MyContract {
    // uint is the key, string is value
    mapping(uint => string) public names;
    mapping(uint => address) public addresses;
    mapping(address => uint) public balances;
    mapping(address => bool) public hasVoted;
    // nested mappings
    mapping(address => mapping(uint => bool)) public myMapping;
}

// This should be on another file
// Manipulating mappings
contract MyContract {
    // Reader function
    mapping(uint => string) public myMapping;

    function get(uint _id) public view returns (string memory) {
        return myMapping[_id];
    }

    function set(uint _id, string memory _value) public {
        myMapping[_id] = _value;
    }

    function remove(uint _id) public {
        // Resets the value to the default value
        delete myMapping[_id];
    }
}
