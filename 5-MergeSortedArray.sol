// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

contract MergeSortedArray {
	/**
	 * @notice 合并两个已排序的数组，返回合并后的已排序数组
	 * @param nums1 第一个已排序的数组
	 * @param nums2 第二个已排序的数组
	 * @return 合并后的已排序数组
	 */
	function merge(uint[] memory nums1, uint[] memory nums2) public pure returns (uint[] memory) {
		uint len1 = nums1.length;
		uint len2 = nums2.length;

		if (len1 == 0) {
			return nums2;
		}
		if (len2 == 0) {
			return nums1;
		}

		uint[] memory result = new uint[](len1 + len2);

		uint i = 0;
		uint j = 0;
		uint k = 0;

		// Gas 优化：使用 unchecked 块
		unchecked {
			while (i < len1 && j < len2) {
				if (nums1[i] < nums2[j]) {
					result[k] = nums1[i];
					i++;
				} else {
					result[k] = nums2[j];
					j++;
				}
				k++;
			}

			while (i < len1) {
				result[k++] = nums1[i++];
			}

			while (j < len2) {
				result[k++] = nums2[j++];
			}
		}

		return result;
	}
}