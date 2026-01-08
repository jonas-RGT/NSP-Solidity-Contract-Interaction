//SPDX-License-Identifier:Unlicensed
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../src/DataHolder.sol";
import "../src/DataUser.sol";

contract DataInteraction is Test {
    DataHolder holder;
    DataUser user;

    address owner = address(1);
    address other = address(2);

    function setUp() public {
        vm.startPrank(owner);
        holder = new DataHolder();
        user = new DataUser(address(holder));
        vm.stopPrank();
    }

    function testOwnerCanupdate() public {
        vm.startPrank(owner);
        user.updateData(42);
        uint256 stored = user.readData();
        assertEq(stored, 42);
        vm.stopPrank();
    }

    function testNonOwnerCannotUpdate() public {
        vm.startPrank(other);
        vm.expectRevert("Not authorized");
        user.updateData(123);
        vm.stopPrank();
    }

    function testReadIsPublic() public {
        vm.startPrank(owner);
        user.updateData(777);
        vm.stopPrank();

        vm.startPrank(other);
        uint256 val = user.readData();
        assertEq(val, 777);
        vm.stopPrank();
    }
}
