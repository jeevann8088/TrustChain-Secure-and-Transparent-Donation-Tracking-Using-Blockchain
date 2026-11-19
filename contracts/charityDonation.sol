// contracts/CharityDonation.sol
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract CharityDonation {
    address public owner;

    struct Donation {
        address donor;
        uint256 amount;
        uint256 timestamp;
        string institutionId;
    }

    struct Institution {
        string id;
        string name;
        string description;
        address wallet;
        bool approved;
    }

    struct FundUsage {
        string institutionId;
        string description;
        uint256 amount;
        uint256 timestamp;
        address reportedBy;
    }

    Donation[] public donations;
    FundUsage[] public fundUsages;
    mapping(string => Institution) public institutions;
    string[] public institutionIds;

    event DonationReceived(address indexed donor, uint256 amount, string institutionId);
    event InstitutionRegistered(string indexed institutionId);
    event InstitutionApproved(string indexed institutionId);
    event FundUsageReported(string indexed institutionId, uint256 amount, string description, address indexed reportedBy);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not authorized");
        _;
    }

    modifier onlyOwnerOrInstitution(string memory institutionId) {
        require(
            msg.sender == owner || msg.sender == institutions[institutionId].wallet,
            "Only owner or institution wallet can report usage"
        );
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function registerInstitution(string memory id, string memory name, string memory description, address wallet) external {
        require(bytes(id).length > 0, "Institution id is required");
        require(wallet != address(0), "Invalid institution wallet");
        require(bytes(institutions[id].id).length == 0, "Institution already exists");

        institutions[id] = Institution(id, name, description, wallet, false);
        institutionIds.push(id);
        emit InstitutionRegistered(id);
    }

    function approveInstitution(string memory id) external onlyOwner {
        require(bytes(institutions[id].id).length > 0, "Institution does not exist");
        institutions[id].approved = true;
        emit InstitutionApproved(id);
    }

    function donate(string memory institutionId) public payable {
        require(msg.value > 0, "Donation amount must be greater than zero");
        require(institutions[institutionId].approved, "Institution not approved");

        donations.push(Donation(
            msg.sender,
            msg.value,
            block.timestamp,
            institutionId
        ));

        payable(institutions[institutionId].wallet).transfer(msg.value);
        emit DonationReceived(msg.sender, msg.value, institutionId);
    }

    function addFundUsage(
        string memory institutionId,
        string memory description,
        uint256 amount
    ) external onlyOwnerOrInstitution(institutionId) {
        require(institutions[institutionId].approved, "Institution not approved");
        require(amount > 0, "Usage amount must be greater than zero");
        require(bytes(description).length > 0, "Usage description is required");

        fundUsages.push(FundUsage(
            institutionId,
            description,
            amount,
            block.timestamp,
            msg.sender
        ));

        emit FundUsageReported(institutionId, amount, description, msg.sender);
    }

    function getAllDonations() public view returns (Donation[] memory) {
        return donations;
    }

    function getInstitutions() public view returns (Institution[] memory) {
        Institution[] memory result = new Institution[](institutionIds.length);
        for(uint i = 0; i < institutionIds.length; i++) {
            result[i] = institutions[institutionIds[i]];
        }
        return result;
    }

    function getAllFundUsages() public view returns (FundUsage[] memory) {
        return fundUsages;
    }
}
