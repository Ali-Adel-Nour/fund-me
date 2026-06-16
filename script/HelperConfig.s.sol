pragma solidity ^0.8.18;

import {Script} from "lib/forge-std/src/Script.sol";
import {MockV3Aggregator} from "../test/mocks/MockV3Aggregator.sol";



contract HelperConfig {

    struct NetworkConfig {
        address priceFeed;
    }
  uint8 public constant DECIMALS = 8;
  int256 public constant INITIAL_PRICE = 2000e8;

    NetworkConfig public s_activeNetworkConfig;

    constructor() {
        if (block.chainid == 11155111) {
            s_activeNetworkConfig = getSepoliaEthConfig();
        } else {
            s_activeNetworkConfig = getAnvilEthConfig();
        }
    }

    function getSepoliaEthConfig() public pure returns (NetworkConfig memory) {
       NetworkConfig memory sepoliaConfig = NetworkConfig({
           priceFeed: 0x694AA176839983973a1ADf3A26411E0EEDeC747
       });
       return sepoliaConfig;
    }

    function getAnvilEthConfig() public returns (NetworkConfig memory) {
    vm.startBroadcast();
    mockPriceFeed = new MockV3Aggregator(DECIMALS, INITIAL_PRICE);
    vm.stopBroadcast();
​
    NetworkConfig memory anvilConfig = NetworkConfig({
        priceFeed: address(mockPriceFeed)
    });
​
    return anvilConfig;
}
}