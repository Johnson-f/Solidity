// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.0;

// Events can subscribe to an external consumer to find out when a function
// or something inside of a function has been called

contract MyContract {
    string public message = "Hello World";

    // Index mean i can only subscribe to events that pertain this user
    event MessageUpdated(
        address indexed _user,
        string _message
    );

    function updateMessage(string memory _message) public {
        message = _message;
        emit MessageUpdated(msg.sender, _message);
    }
}

