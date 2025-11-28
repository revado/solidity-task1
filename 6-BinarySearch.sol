// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

contract BinarySearch {
	/**
	 * @notice 在已排序数组中查找目标
	 * @param nums 已排序的数组
	 * @param target 目标值
	 * @return 目标值的索引，如果不存在则返回 uint256.max
	 */
	function search(int256[] memory nums, int256 target) public pure returns (uint256) {
		uint256 len = nums.length;
		if (len == 0) {
			return type(uint256).max;
		}

		uint256 left = 0;
		uint256 right = len;

		while (left < right) {
			// 防止溢出
			uint256 mid = left + (right - left) / 2;

			if (nums[mid] == target) {
				return mid;
			} else if (nums[mid] < target) {
				left = mid + 1;
			} else {
				right = mid;
			}
		}

		return type(uint256).max;
	}
}