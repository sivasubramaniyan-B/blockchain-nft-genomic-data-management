// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract GenomicDataNFT {
    struct GenomicData {
        uint id;
        string dataHash;
        address owner;
        bool isPublic;
    }

    mapping(uint => GenomicData) public genomicData;
    mapping(uint => mapping(address => bool)) public accessPermission;
    mapping(address => uint) public balanceOf;
    mapping(uint => address) public ownerOf;

    uint public tokenCount;

    event DataRegistered(uint id, string dataHash, address owner);
    event AccessGranted(uint id, address researcher);
    event AccessRevoked(uint id, address researcher);
    event Transfer(address from, address to, uint id);

    function registerGenomicData(string memory _dataHash) public {
        tokenCount++;
        genomicData[tokenCount] = GenomicData(tokenCount, _dataHash, msg.sender, false);
        ownerOf[tokenCount] = msg.sender;
        balanceOf[msg.sender]++;
        emit DataRegistered(tokenCount, _dataHash, msg.sender);
        emit Transfer(address(0), msg.sender, tokenCount);
    }

    function grantAccess(uint _id, address _researcher) public {
        require(ownerOf[_id] == msg.sender, "Not the owner");
        accessPermission[_id][_researcher] = true;
        emit AccessGranted(_id, _researcher);
    }

    function revokeAccess(uint _id, address _researcher) public {
        require(ownerOf[_id] == msg.sender, "Not the owner");
        accessPermission[_id][_researcher] = false;
        emit AccessRevoked(_id, _researcher);
    }

    function checkAccess(uint _id, address _user) public view returns (bool) {
        return ownerOf[_id] == _user || accessPermission[_id][_user];
    }

    function transferOwnership(uint _id, address _newOwner) public {
        require(ownerOf[_id] == msg.sender, "Not the owner");
        require(_newOwner != address(0), "Invalid address");
        balanceOf[msg.sender]--;
        balanceOf[_newOwner]++;
        ownerOf[_id] = _newOwner;
        genomicData[_id].owner = _newOwner;
        emit Transfer(msg.sender, _newOwner, _id);
    }
}
