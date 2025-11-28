// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

contract IntToRoman {
	uint8 constant SYMBOL_COUNT = 13; // 罗马数字符号数量

	/**
	 * @notice 将整数转换为罗马数字
	 * @param num 数字（范围：[1,3999]）
	 * @return 对应的罗马数字
	 */
	function convert(uint16 num) public pure returns (string memory) {
		require(num > 0 && num < 4000, "Number must be between 1 and 3999");

		string[SYMBOL_COUNT] memory symbols = ["M", "CM", "D", "CD", "C", "XC", "L", "XL", "X", "IX", "V", "IV", "I"];
		uint16[SYMBOL_COUNT] memory values = [uint16(1000), 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1];

		string memory result = "";

		unchecked {
			for (uint8 i = 0; i < SYMBOL_COUNT; i++) {
				while (num >= values[i]) {
					result = string(abi.encodePacked(result, symbols[i]));
					num -= values[i];
				}
			}
		}

		return result;
	}
}