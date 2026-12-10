// SPDX-Licence-Identifier: MIT 
pragma solidity ^0.8.20;

contract ScholarshipFund {
    address public owner;
    uint256 public totalFunds;

    struct Applicant {
        address wallet;
        string name;
        string ipfsHash;
        uint256 votes;
        bool rewarded;
    }

    mapping(uint256 => Applicant) public applicants;
    mapping(address => bool) public sponsors;
    uint256 public applicantCount;

    constructor() {
        owner = msg.sender;
    }

    // --- Фінансування ---
    function donate() external payable {
        require(msg.value > 0, 'No funds sent');
        totalFunds += msg.value;
        sponsors[msg.sender] = true;
    }

    // --- Подання заявки ---
    function applyForScholarship(string memory _name, string memory _ipfsHash) external{
        applicants[applicantCount] = Applicant({
            wallet: msg.sender,
            name: _name,
            ipfsHash: _ipfsHash,
            votes: 0,
            rewarded: false
        });
        applicantCount++;
    }

    // --- Голосування ---
    function vote(uint256 _applicantId) external {
        require(sponsors[msg.sender], 'Only sponsors can vote');
        applicants[_applicantId].votes++;
    }

    // --- Виплата стипендії ---
    function rewart(uint256 _applicantId, uint _amount) external{
        require(msg.sender == owner, 'Only owner');
        require(!applicants[_applicantId].rewarded, 'Already rewarded');
        require(_amount <= address(this).balance, 'Insufficient funds');
        applicants[_applicantId].rewarded = true;
        payable(applicants[_applicantId].wallet).transfer(_amount);
    }
    
    // --- Перегляд балансу ---
    function getBalance() external view returns (uint256){
        return address(this).balance;
    }
}