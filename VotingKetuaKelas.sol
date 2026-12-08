// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

/// @title Voting Ketua Kelas Berbasis Blockchain
/// @notice Smart contract untuk pemungutan suara ketua kelas.
/// @dev Satu alamat wallet hanya dapat memberikan satu suara dalam satu deployment.
contract VotingKetuaKelas {
    address public owner;
    bool public votingOpen;
    bool public votingStarted;
    uint256 public totalVotes;

    struct Candidate {
        string name;
        uint256 voteCount;
    }

    Candidate[] private candidates;

    mapping(address => bool) public hasVoted;

    event CandidateAdded(string name);
    event VotingStarted();
    event VoteSubmitted(address voter, uint256 candidateIndex);
    event VotingStopped();

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Hanya owner yang boleh");
        _;
    }

    /// @notice Menambahkan kandidat sebelum pemungutan suara dimulai.
    function addCandidate(string memory name) public onlyOwner {
        require(!votingStarted, "Voting sudah pernah dimulai");
        require(bytes(name).length > 0, "Nama tidak boleh kosong");

        candidates.push(Candidate(name, 0));
        emit CandidateAdded(name);
    }

    /// @notice Membuka pemungutan suara. Minimal harus ada dua kandidat.
    function startVoting() public onlyOwner {
        require(!votingStarted, "Voting sudah pernah dimulai");
        require(candidates.length >= 2, "Minimal harus ada 2 kandidat");

        votingStarted = true;
        votingOpen = true;
        emit VotingStarted();
    }

    /// @notice Memberikan satu suara kepada kandidat berdasarkan indeks.
    function vote(uint256 candidateIndex) public {
        require(votingOpen, "Voting belum dibuka atau sudah ditutup");
        require(!hasVoted[msg.sender], "Anda sudah memberikan suara");
        require(candidateIndex < candidates.length, "Kandidat tidak ditemukan");

        hasVoted[msg.sender] = true;
        candidates[candidateIndex].voteCount++;
        totalVotes++;

        emit VoteSubmitted(msg.sender, candidateIndex);
    }

    /// @notice Menutup pemungutan suara. Hanya dapat dilakukan oleh owner.
    function stopVoting() public onlyOwner {
        require(votingOpen, "Voting belum dibuka atau sudah ditutup");

        votingOpen = false;
        emit VotingStopped();
    }

    /// @notice Mengembalikan jumlah kandidat yang terdaftar.
    function getCandidateCount() public view returns (uint256) {
        return candidates.length;
    }

    /// @notice Mengembalikan nama dan jumlah suara kandidat.
    function getCandidate(uint256 index)
        public
        view
        returns (string memory name, uint256 voteCount)
    {
        require(index < candidates.length, "Kandidat tidak ditemukan");

        Candidate storage candidate = candidates[index];
        return (candidate.name, candidate.voteCount);
    }
}
