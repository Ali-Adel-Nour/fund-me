// SPDK-Licencse-Identifier: MIT
pragma solidity ^0.8.18;
import "forge-std/Test.sol";
import {FundMe} from "../src/FundMe.sol";

contract FundMeTest is Test {
    FundMe public fundMe;
 
    function setUp() external {
            FundMe fundMe = new FundMe();
    }

    function testMinimumDollarIsFive() public{
        assertEq(fundMe.MINIMUM_USD(), 5 * 10 ** 18);
    }

    function testPriceFeedVersionIsAccurate() public {
        uint256 version = fundMe.getVersion();
        assertEq(version, 4);
    }
}