// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Appointment {
    struct AccessGrant {
        address doctor;
        string patientId;
        uint256 startTime;
        uint256 endTime;
        bool isActive;
    }

    mapping(bytes32 => AccessGrant) public appointments;
    
    event AccessGranted(address indexed doctor, string indexed patientId, uint256 startTime, uint256 endTime);
    event AccessRevoked(address indexed doctor, string indexed patientId);

    function createAppointment(
        address _doctor,
        string memory _patientId,
        uint256 _startTime,
        uint256 _endTime
    ) public {
        bytes32 appointmentId = keccak256(abi.encodePacked(_doctor, _patientId, _startTime));
        appointments[appointmentId] = AccessGrant({
            doctor: _doctor,
            patientId: _patientId,
            startTime: _startTime,
            endTime: _endTime,
            isActive: true
        });

        emit AccessGranted(_doctor, _patientId, _startTime, _endTime);
    }

    function checkAccess(
        address /*_doctor*/,
        string memory /*_patientId*/
    ) public pure returns (bool) {
        // This is a simplified check. In a real scenario, we might iterate or use a more complex mapping
        // For this task, we will verify if the current time falls within any appointment window.
        // Usually, the backend would pass the appointmentId, but here we can check the general access logic.
        return false; // Placeholder for backend-driven validation or specific lookup
    }
    
    // Improved check function that takes an appointment identifier
    function verifyAppointmentAccess(bytes32 _appointmentId) public view returns (bool) {
        AccessGrant memory grant = appointments[_appointmentId];
        if (!grant.isActive) return false;
        if (block.timestamp >= grant.startTime && block.timestamp <= grant.endTime) {
            return true;
        }
        return false;
    }
}
