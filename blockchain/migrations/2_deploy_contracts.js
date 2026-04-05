const PatientData = artifacts.require("PatientData");
const Appointment = artifacts.require("Appointment");

module.exports = function (deployer) {
    deployer.deploy(PatientData);
    deployer.deploy(Appointment);
};
