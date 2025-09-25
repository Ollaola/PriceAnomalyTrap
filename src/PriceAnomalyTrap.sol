// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ITrap} from "drosera-contracts/interfaces/ITrap.sol";

interface IPriceOracle {
    function latestAnswer() external view returns (int256);
}

contract PriceAnomalyTrap is ITrap {
    // Example: Chainlink price feed for a token
    address public constant ORACLE = 0xSomeOracleAddress;

    // Deviation threshold in basis points (e.g. 2000 = 20%)
    uint256 public constant THRESHOLD_BPS = 2000;

    function collect() external view override returns (bytes memory) {
        int256 price = IPriceOracle(ORACLE).latestAnswer();
        return abi.encode(price);
    }

    function shouldRespond(bytes[] calldata data)
        external
        pure
        override
        returns (bool, bytes memory)
    {
        if (data.length < 3) {
            // need at least 3 samples for an average
            return (false, "");
        }

        uint256 total = 0;
        uint256 count = data.length - 1; // exclude latest for avg

        for (uint256 i = 0; i < count; i++) {
            int256 p = abi.decode(data[i], (int256));
            total += uint256(p);
        }

        uint256 avg = total / count;
        uint256 latest = uint256(abi.decode(data[data.length - 1], (int256)));

        if (avg == 0) return (false, "");

        // absolute percentage deviation
        uint256 deviation = latest > avg
            ? ((latest - avg) * 10000) / avg
            : ((avg - latest) * 10000) / avg;

        if (deviation >= THRESHOLD_BPS) {
            return (true, abi.encode(avg, latest, deviation));
        }

        return (false, "");
    }
}
