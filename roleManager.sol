// SPDX-License-Identifier: MIT
pragma solidity >=0.7.0 <0.9.0;

contract RoleManager {

    struct Role {
        string id; // unique token id
        string role; // description of the role
        string from; // where this person plays this role
        bool active; // if it still makes sense in the real world
        string owner; // who plays this role in the current time
    }

    event RoleCreated(string id, string role, string name);
    event RoleTransferred(string id, string oldOwner, string newOwner);

    mapping(string => Role) private roles;

    modifier roleExists(string memory _id) {
        require(roles[_id].active, "This role does not exist.");
        _;
    }

    modifier roleDontExists(string memory _id) {
        require (!(roles[_id].active), "This role already exists.");
        _;
    }

    function createRole(string memory _id, string memory _role, string memory _from, string memory _to) public 
    roleDontExists(_id) {
        // storing new identity
        roles[_id] = Role(_id, _role, _from, true, _to);
        // calling event
        emit RoleCreated(_id, _role, _from);
    }
    
    function getInfoFromRole(string memory _id) public view roleExists(_id) 
    returns (string memory id, string memory role, string memory from, bool active, string memory owner) {
        Role memory r = roles[_id];
        return (r.id, r.role, r.from, r.active, r.owner);
    }

    function transferRole(string memory _id, string memory newOwner) public
    roleExists(_id) {
        require(bytes(newOwner).length > 0, "Owner name cannot be empty");
        string memory oldOwner = roles[_id].owner;
        roles[_id].owner = newOwner;
        emit RoleTransferred(_id, oldOwner, newOwner);
    }
}