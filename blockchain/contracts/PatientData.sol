// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PatientData {
    struct DataLog {
        string patientId;
        address creator;
        string dataHash;
        uint256 timestamp;
    }

    mapping(string => DataLog[]) private patientLogs;
    
    event DataCreated(string indexed patientId, address indexed creator, string dataHash, uint256 timestamp);

    function logDataCreation(string memory _patientId, string memory _dataHash) public {
        DataLog memory newLog = DataLog({
            patientId: _patientId,
            creator: msg.sender,
            dataHash: _dataHash,
            timestamp: block.timestamp
        });
        
        patientLogs[_patientId].push(newLog);
        emit DataCreated(_patientId, msg.sender, _dataHash, block.timestamp);
    }

    function getPatientLogs(string memory _patientId) public view returns (DataLog[] memory) {
        return patientLogs[_patientId];
    }
}
