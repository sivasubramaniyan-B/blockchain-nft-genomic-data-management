// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract SupplyChain {
    enum Stage { Manufactured, Shipped, Delivered }

    struct Product {
        uint id;
        string name;
        address owner;
        Stage stage;
    }

    mapping(uint => Product) public products;
    uint public productCount;

    event ProductCreated(uint id, string name, address owner);
    event StageUpdated(uint id, Stage stage, address owner);

    function createProduct(string memory _name) public {
        productCount++;
        products[productCount] = Product(productCount, _name, msg.sender, Stage.Manufactured);
        emit ProductCreated(productCount, _name, msg.sender);
    }

    function shipProduct(uint _id) public {
        require(products[_id].owner == msg.sender, "Not the owner");
        require(products[_id].stage == Stage.Manufactured, "Invalid stage");
        products[_id].stage = Stage.Shipped;
        emit StageUpdated(_id, Stage.Shipped, msg.sender);
    }

    function deliverProduct(uint _id) public {
        require(products[_id].owner == msg.sender, "Not the owner");
        require(products[_id].stage == Stage.Shipped, "Invalid stage");
        products[_id].stage = Stage.Delivered;
        emit StageUpdated(_id, Stage.Delivered, msg.sender);
    }

    function getProduct(uint _id) public view returns (uint, string memory, address, Stage) {
        Product memory p = products[_id];
        return (p.id, p.name, p.owner, p.stage);
    }
}
