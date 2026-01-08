//SPDX-License-Identifier:Unlicensed
pragma solidity ^0.8.13;

import "./IDataHolder.sol";

contract DataUser {
    IDataHolder public dataHolder;
    address public owner;

    constructor(address _dataHolder) {
        dataHolder = IDataHolder(_dataHolder);
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not authorized");
        _;
    }

    function updateData(uint256 _data) external onlyOwner {
        dataHolder.setData(_data);
    }

    function readData() external view returns (uint256) {
        return dataHolder.getData();
    }
}
