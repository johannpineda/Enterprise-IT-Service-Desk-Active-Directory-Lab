<div align="center">

# 🏢 Enterprise IT Service Desk & Active Directory Lab

### Enterprise Help Desk • Active Directory • ITIL • PowerShell Automation

<img src="https://img.shields.io/badge/Windows_Server-2022-0078D6?style=for-the-badge&logo=windows&logoColor=white" />
<img src="https://img.shields.io/badge/Active_Directory-Administration-4CAF50?style=for-the-badge" />
<img src="https://img.shields.io/badge/PowerShell-Automation-5391FE?style=for-the-badge&logo=powershell&logoColor=white" />
<img src="https://img.shields.io/badge/ITIL-Service_Management-purple?style=for-the-badge" />
<img src="https://img.shields.io/badge/osTicket-ITSM-orange?style=for-the-badge" />

<br>

### 🎯 Simulating Real Enterprise IT Operations

From Service Desk Analyst ➜ L2 Support ➜ Junior Systems Administrator

</div>

---

# 📌 Project Overview

This project recreates a realistic enterprise IT support environment used by medium-to-large organizations.

The lab demonstrates:

✅ Active Directory Administration

✅ Identity & Access Management (IAM)

✅ IT Service Management (ITSM)

✅ ITIL-aligned Operations

✅ PowerShell Automation

✅ Incident Response & Troubleshooting

✅ SLA Tracking & Reporting

---

# 🏗️ Enterprise Architecture

<p align="center">

<img src="docs/architecture/network-diagram.png" width="900">

</p>

---

# 🖥️ Infrastructure Stack

| Component          | Technology          |
| ------------------ | ------------------- |
| Domain Controller  | Windows Server 2022 |
| Directory Services | Active Directory DS |
| Authentication     | Kerberos            |
| DNS                | Microsoft DNS       |
| Client Systems     | Windows 10 / 11     |
| File Services      | SMB Shares          |
| ITSM Platform      | osTicket            |
| Automation         | PowerShell          |
| Reporting          | CSV / HTML Reports  |

---

# 🧠 Active Directory Design

## Organizational Units

```text
CORP
│
├── HR
├── Finance
├── Engineering
├── IT
├── Workstations
└── Service Accounts
```

### 🔐 Role-Based Access Control

* Security Groups
* Departmental Permissions
* NTFS Access Controls
* Share-Level Permissions

<p align="center">
<img src="docs/screenshots/active-directory/ou-structure.png" width="850">
</p>

---

# ⚙️ Group Policy Management

Implemented enterprise security controls through GPOs:

### Password Policies

* Minimum Length: 14
* Complexity Requirements
* Account Lockout Protection

### Endpoint Restrictions

* Control Panel Disabled
* USB Restrictions
* Command Prompt Restrictions

### Drive Mapping

* H: HR Share
* F: Finance Share
* E: Engineering Share

<p align="center">
<img src="docs/screenshots/gpo/gpo-dashboard.png" width="850">
</p>

---

# 🎫 IT Service Management (ITIL)

## Service Catalog

| Service              | Status |
| -------------------- | ------ |
| Password Reset       | ✅      |
| Software Install     | ✅      |
| VPN Access Request   | ✅      |
| Employee Onboarding  | ✅      |
| Employee Offboarding | ✅      |
| Access Requests      | ✅      |

---

## ITIL Processes

| Process             | Implemented |
| ------------------- | ----------- |
| Incident Management | ✅           |
| Service Requests    | ✅           |
| Change Management   | ✅           |
| Problem Management  | ✅           |

<p align="center">
<img src="docs/screenshots/osticket/service-desk-dashboard.png" width="900">
</p>

---

# 👤 Identity Lifecycle Management

## Employee Onboarding

```mermaid
flowchart LR

HR_Request --> User_Creation
User_Creation --> Group_Assignment
Group_Assignment --> File_Access
File_Access --> Ticket_Closure
```

### Automated Actions

* AD User Creation
* Security Group Assignment
* File Access Provisioning
* Audit Log Creation

---

## Department Transfers

Engineering ➜ Finance

Automated Process:

* Remove Previous Permissions
* Assign New Security Groups
* Update File Access
* Generate Audit Record

---

## Employee Offboarding

* Disable Account
* Remove Group Memberships
* Archive User Data
* Generate Compliance Report

---

# 🤖 PowerShell Automation

### Scripts Included

| Script             | Purpose              |
| ------------------ | -------------------- |
| New-ADUser.ps1     | User Creation        |
| BulkUserImport.ps1 | CSV Provisioning     |
| PasswordReset.ps1  | Password Resets      |
| InactiveUsers.ps1  | Account Auditing     |
| AuditReport.ps1    | Compliance Reporting |

---

# 🚨 Enterprise Incident Simulations

## Incident #1 — Account Lockout

### Symptoms

User unable to authenticate.

### Root Cause

Password policy violations triggered account lockout.

### Resolution

* Investigated Event Viewer
* Confirmed lockout source
* Reset password
* Restored access

---

## Incident #2 — Finance Folder Access Denied

### Root Cause

Missing Security Group Membership

### Resolution

RBAC permissions corrected.

---

## Incident #3 — Broken Group Policy

### Root Cause

Incorrect Security Filtering

### Resolution

Policy links corrected and replicated.

---

## Incident #4 — Shared Drive Outage

### Root Cause

File Service Failure

### Resolution

Service restarted and validated.

---

# 📊 SLA Management

| Priority | Response Time | Resolution Time |
| -------- | ------------- | --------------- |
| 🔴 P1    | 15 Minutes    | 2 Hours         |
| 🟠 P2    | 1 Hour        | 4 Hours         |
| 🟡 P3    | 4 Hours       | 1 Day           |
| 🟢 P4    | 1 Day         | 3 Days          |

<p align="center">
<img src="docs/screenshots/reporting/sla-dashboard.png" width="850">
</p>

---

# 📈 Operations Reporting

### Monthly Metrics

| KPI               | Value |
| ----------------- | ----- |
| Tickets Processed | 127   |
| SLA Compliance    | 96%   |
| Password Resets   | 42    |
| Access Requests   | 31    |
| Software Installs | 18    |
| Escalations       | 12    |

---

# 🔍 Audit & Compliance

Tracked Events:

* User Creation
* User Modification
* Group Membership Changes
* Password Resets
* Access Approvals
* User Terminations

Generated Reports:

* CSV Exports
* HTML Reports
* Audit Trails

---

# 🛠️ Skills Demonstrated

<div align="center">

Active Directory • Windows Server • Group Policy

PowerShell • ITSM • ITIL

Identity Management • RBAC

Incident Response • Troubleshooting

Documentation • Reporting

</div>

---

# 🎯 Business Impact

This project demonstrates enterprise-level support operations, identity lifecycle management, automation, troubleshooting, and service management practices commonly used by IT Support Analysts, Service Desk Engineers, and Junior Systems Administrators.

### Key Outcomes

✅ Reduced manual provisioning through automation

✅ Enforced security through RBAC and GPOs

✅ Improved service delivery with SLA tracking

✅ Simulated real-world enterprise troubleshooting

✅ Generated auditable operational reporting

---

<div align="center">

### ⭐ If you found this project useful, feel free to star the repository.

</div>
