# 🏥 Comprehensive Healthcare Management System - Unified WorkspaceAI Platform

A state-of-the-art, secure, and decentralized Healthcare Management System (HMS) designed to streamline medical records, appointments, and hospital workflows. Leveraging a multi-role architecture, real-time communication, and blockchain technology for immutable health data storage.

---

## 🏗️ Project Architecture

```mermaid
graph TD
    subgraph Frontend [React Frontend (client)]
        A[Vite/React UI] --> B[Tailwind CSS Styling]
        A --> C[Socket.io-client]
        A --> D[Axios API calls]
    end

    subgraph Backend [Express Backend (server)]
        E[Express Server] --> F[MongoDB/Mongoose]
        E --> G[Socket.io Real-time]
        E --> H[Web3.js Middleware]
        E --> I[JWT Auth]
    end

    subgraph Blockchain [Decentralized Layer (blockchain)]
        J[Ethereum Smart Contracts]
        J --> K[Appointment.sol]
        J --> L[PatientData.sol]
    end

    %% Interactions
    A --- E
    E --- J
    E --- F
```

---

## ⚡ Key Features & Project Analysis

### 1. 🔐 Role-Based Access Control (RBAC)
The system is divided into multiple roles with dedicated dashboards:
- **Patient**: Dashboard for booking appointments, viewing medical history, and chatting with doctors.
- **Doctor**: Interface for managing patients, writing prescriptions, and conducting consultations.
- **Receptionist**: Handles appointment scheduling and patient registration.
- **Lab Technician**: Manage laboratory reports and update diagnostic data.
- **Pharmacist**: Manage medicine inventory and prescription fulfillment.
- **Admin**: Complete system overview, audit logs, and user management.

### 2. 🛡️ Blockchain Integration
Immutable storage for sensitive medical data:
- **Patient EMR**: Patient history and diagnostic data securely hashed on the blockchain.
- **Appointment Logs**: Transparent tracking of appointment status and history to prevent tampering.

### 3. 💬 Real-Time Communication
- Integrated Socket.IO for seamless messaging between doctors and patients.
- Instant notifications for appointment updates and lab report readiness.

### 4. 📂 System Modules
- **Authentication**: JWT-based login with role-specific redirections.
- **Appointment Management**: Comprehensive flow from booking to finalization.
- **Electronic Medical Records (EMR)**: Digital vault for patient lab results, consultations, and prescriptions.
- **Laboratory Management**: Workflow for test scheduling and report generation.
- **Pharmacy Management**: Live medicine inventory tracking and prescription processing.
- **Login Logs & Auditing**: Security logging for transparency.

---

## 🛠️ Tech Stack & Technologies Used

### Frontend (`/client`)
- **Framework**: React 19 (Vite)
- **Styling**: Tailwind CSS 4.x
- **Icons**: Lucide React
- **Router**: React Router 7
- **Communication**: Socket.io-client, Axios

### Backend (`/server`)
- **Runtime**: Node.js / Express 5.x
- **Database**: MongoDB (Mongoose 9.x)
- **Security**: JWT, BcryptJS
- **Blockchain Interface**: Web3.js
- **Utils**: Node-cron (scheduled tasks), Nodemailer (email notifications)

### Blockchain (`/blockchain`)
- **Languages**: Solidity
- **Tools**: Truffle Suite, Ganache (recommended for dev)

---

## 📂 Folder Structure Analysis

```text
healthcare-system/
├── blockchain/         # Solidity smart contracts and migrations
│   ├── contracts/      # Appointment.sol, PatientData.sol
│   ├── migrations/     # Deployment scripts
│   └── truffle-config.js
├── client/             # Vite + React Frontend
│   ├── src/            # Components, Hooks, Contexts, Pages
│   ├── public/         # Static assets
│   └── vite.config.js
├── server/             # Express.js Backend
│   ├── controllers/    # Business logic handlers
│   ├── models/         # Mongoose Schemas (User, Patient, Appointment, etc.)
│   ├── routes/         # API Route definitions
│   ├── sockets/        # Real-time message handlers
│   ├── services/       # Middleware and external integrations
│   └── server.js       # Entry point
└── vault-cluster-*.json # Deployment/Security configurations
```

---

## 🚀 Installation & Setup

### Prerequisites
- Node.js (v18+)
- MongoDB (Running locally or Atlas)
- Truffle / Ganache (For blockchain deployment)

### 1. Setup Backend
```bash
cd server
npm install
# Create .env file based on existing .env structure
npm run dev
```

### 2. Setup Frontend
```bash
cd client
npm install
npm run dev
```

### 3. Setup Blockchain
```bash
cd blockchain
npm install
truffle migrate --reset
```

---

## 📜 Full Project Analysis Summary
This project represents a full-stack, enterprise-grade medical platform. By combining **Modern Web Tech** (React/Express/MongoDB) with **Web3** (Solidity/Ethereum), it addresses the critical need for data integrity and real-time responsiveness in healthcare. The modular approach to models (Consultation, Medicine, Prescription, etc.) ensures the system is scalable and easy to maintain.

---

**Developed for Final Year Project**
Built by Antigravity AI
