// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Vote {
    struct Proposal {
        uint256 id;
        string description;
        uint256 votesFor;
        uint256 votesAgainst;
    }

    Proposal[] public proposals;
    mapping(uint256 => mapping(address => bool)) public hasVoted;
    address public owner;

    event VoteCast(uint256 indexed proposalId, address indexed voter, bool support);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function createProposal(string memory _desc) external onlyOwner {
        require(bytes(_desc).length > 0, "Empty description");
        uint256 id = proposals.length;
        proposals.push(Proposal(id, _desc, 0, 0));
    }

    function vote(uint256 _id, bool _support) external {
        require(_id < proposals.length, "Proposal not exist");
        require(!hasVoted[_id][msg.sender], "Already voted");
        
        if (_support) {
            proposals[_id].votesFor++;
        } else {
            proposals[_id].votesAgainst++;
        }
        hasVoted[_id][msg.sender] = true;
        emit VoteCast(_id, msg.sender, _support);
    }

    function getProposal(uint256 _id) external view returns (uint256, string memory, uint256, uint256) {
        require(_id < proposals.length, "Proposal not exist");
        Proposal memory p = proposals[_id];
        return (p.id, p.description, p.votesFor, p.votesAgainst);
    }

    function getCount() external view returns (uint256) {
        return proposals.length;
    }
}