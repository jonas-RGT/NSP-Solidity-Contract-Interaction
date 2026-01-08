//SPDX-License-Identifier: Unlicensed
pragma solidity ^0.8.13;

contract DataHolder {
    uint256 public data;

    function setData(uint256 _data) external {
        data = _data;
    }

    function getData() external view returns (uint256) {
        return data;
    }
}
