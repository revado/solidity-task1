// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

contract ReverseString {
	/**
	 * @notice 反转字符串（按字节反转）
	 * @param str 字符串
	 * @return 反转后的字符串
	 */
	function reverse(string memory str) public pure returns (string memory) {
		bytes memory src = bytes(str);
		uint256 len = src.length;

		// 空字符串直接返回
		if (len == 0) {
			return str;
		}

		bytes memory dest = new bytes(len);

		// Gas 优化：使用 unchecked 避免不必要的溢出检查，提前计算 len - 1
		uint256 lastIndex = len - 1;
		unchecked {
			for (uint256 i = 0; i < len; i++) {
				dest[i] = src[lastIndex - i];
			}
		}

		return string(dest);
	}
}