//SPDX-License-Identifier:Unlicensed
pragma solidity ^0.8.13;

interface IDataHolder {
    function setData(uint256 _data) external;
    function getData() external view returns (uint256);
}
