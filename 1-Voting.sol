// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.28;

contract Voting {
	// 当前投票轮次
	uint256 public currentRound;

	// 轮次 => 候选人 => 得票数
	mapping(uint256 => mapping(address => uint256)) public candidateVotes;

	/**
	 * @notice 投票给某位候选人
	 * @param candidate 候选人地址
	 * @param votes 投票数
	 */
	function vote(address candidate, uint256 votes) public {
		require(candidate != address(0), "Invalid candidate address");
		require(votes > 0, "Votes must be greater than 0");

		candidateVotes[currentRound][candidate] += votes;
	}

	/**
	 * @notice 返回某位候选人的得票数
	 * @param candidate 候选人地址
	 * @return 候选人的得票数
	 */
	function getVotes(address candidate) public view returns (uint256) {
		return candidateVotes[currentRound][candidate];
	}

	/// @notice 重置所有候选人的的得票数
	function resetVotes() public {
		// 增加轮次计数器
		currentRound++;
	}
}