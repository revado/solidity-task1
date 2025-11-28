// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

contract RomanToInt {
	/**
	 * @notice 将罗马数字字符串转换为整数
	 * @param roman 罗马数字字符串
	 * @return 转换后的整数值
	 */
	function convert(string memory roman) public pure returns (uint) {
		bytes memory symbolBytes = bytes(roman);
		uint len = symbolBytes.length;

		// 空字符串返回 0
		if (len == 0) {
			return 0;
		}

		uint16 result = 0;
		uint16 prevVal = 0;

		// 反向遍历罗马数字，从右到左
		// 这样可以避免需要提前查看下一个字符，减少 getValue 调用次数
		for (uint i = len; i > 0; i--) {
			uint16 currVal = getValue(symbolBytes[i-1]);

			// 减法规则：如果当前值小于前一个值，则减去
			if (currVal < prevVal) {
				result -= currVal;
			} else {
				result += currVal;
			}

			prevVal = currVal;
		}

		return result;
	}

	/**
	 * @notice 获取罗马数字字符对应的数值
	 * @param symbol 罗马数字字符（I, V, X, L, C, D, M）
	 * @return 对应的数值
	 * @custom:throws "Invalid symbol" 如果字符不是有效的罗马数字符号
	 */
	function getValue(bytes1 symbol) private pure returns (uint16) {
		if (symbol == 'I') {
			return 1;
		} else if (symbol == 'V') {
			return 5;
		} else if (symbol == 'X') {
			return 10;
		} else if (symbol == 'L') {
			return 50;
		} else if (symbol == 'C') {
			return 100;
		} else if (symbol == 'D') {
			return 500;
		} else if (symbol == 'M') {
			return 1000;
		} else {
			revert("Invalid symbol");
		}
	}
}