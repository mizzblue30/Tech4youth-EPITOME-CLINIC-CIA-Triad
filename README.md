# EPITOME-CLINIC-CIA-Triad
## Secure the Digital Clinic

## Epitome Clinic – Cybersecurity Implementation Project

## Project Overview

Secure the Digital Clinic is a practical cybersecurity implementation project focused on protecting the information and digital operations of Epitome Clinic using the Confidentiality, Integrity and Availability (CIA) Triad.

The project demonstrates fundamental security controls through practical exercises conducted in a Windows 11 environment. These exercises cover user access management, file encryption, data integrity verification, backup creation and recovery procedures.

## Project Objectives

- Implement access controls to restrict sensitive information to authorized users.
- Protect patient records through file encryption.
- Demonstrate how unauthorized modifications to information can be detected.
- Establish backup and recovery procedures.
- Demonstrate the importance of recovery time and recovery point objectives.
- Document practical implementations and supporting evidence.

---

## 1. Confidentiality

Objective: Ensure that sensitive clinic information is accessible only to authorized individuals.

**Implementations**

**User Account Creation and Access Management**

- Created seven local Windows user accounts representing clinic personnel.
- Established four local security groups: Doctors, Nurses, Receptionists and Visitors.
- Assigned users to their respective groups to support role-based access management.

**Folder Structure and Access Permissions**

- Created a dedicated directory for confidential clinic records.
- Configured NTFS permissions to control access to patient information.
- Applied permissions according to the responsibilities of the different user groups.

**File Encryption Using EFS**

- Implemented Windows Encrypting File System (EFS) to protect sensitive patient records.
- Verified file encryption using the Windows "cipher" command.
- Confirmed AES encryption with a 256-bit key.

**EFS Certificate and Private-Key Backup**

- Examined the EFS certificate used for file encryption.
- Exported and backed up the certificate and associated private key.

**Data Recovery Agent Configuration**

- Configured a Data Recovery Agent (DRA) to provide an authorized recovery mechanism for encrypted files.
- Verified the recovery certificate configuration.

**EFS Vault Automation – Additional Implementation**

As an extension of the confidentiality implementation, a Windows batch script was developed to automate the creation and encryption of a secure storage directory.

**The automation:**

- Creates a "SecureVault" directory.
- Enables EFS encryption on the directory.
- Ensures new files added to the directory are encrypted automatically.
- Verifies encryption using the "cipher /c" command.
- Generates timestamped execution logs.

The test execution successfully confirmed file encryption, the existing user certificate, the configured recovery certificate and AES 256-bit encryption.

Supporting materials are available under "Confidentiality/EFS-Vault-Automation/".

---

## 2. Integrity

Objective: Ensure that patient information remains accurate and that unauthorized modifications can be detected.

**Implementations**

**Patient Record Creation**

- Created a sample patient record for integrity testing.
- Used fictional patient information to demonstrate the verification process.

**SHA-256 Hash Generation**

- Used PowerShell's "Get-FileHash" command to generate the original SHA-256 hash of the patient record.

**File Modification and Hash Comparison**

- Modified the original patient record.
- Generated a second SHA-256 hash after modification.
- Compared both hash values to demonstrate how changes to a file produce a different hash.

**Digital Signatures**

- Examined the role of digital signatures in verifying document authenticity and integrity.
- Explained the use of private and public keys in signing and signature verification.

---

## 3. Availability

Objective: Ensure that clinic information can be accessed and restored when required.

**Implementations**

**Availability Folder Structure**
Created a dedicated directory containing:

- "Original_Records"
- "Backup_Records"
- "Recovery_Report"

**Patient Record and Backup Creation**

- Created a sample clinic patient record.
- Generated a backup copy.
- Verified the availability of the backup.

**Backup and Recovery Plan**
Documented a backup and recovery strategy covering:

- Daily backup frequency.
- Recovery procedures.
- Backup security.
- RTO and RPO targets.
- Off-site and cloud backup recommendations.

**Recovery Time Objective (RTO)**

- Proposed RTO: 2 hours.
- Simulated the unavailability of an original patient record.
- Restored the record from its backup.
- Recorded an actual recovery time of approximately one minute.

**Recovery Point Objective (RPO)**

- Proposed RPO: 24 hours.
- Demonstrated how changes made after a backup may be lost if the original record becomes unavailable.
- Used the exercise to illustrate the relationship between backup frequency and potential data loss.

**File Restoration and Verification**

- Restored the backup copy to the original records directory.
- Opened the restored file and confirmed that its contents were accessible and readable.

---

## 4. Tools and Technologies

Tool / Technology| Purpose
| --- | --- |
|Windows 11| Practical implementation environment
|Windows Local Users and Groups| Account and group management
|NTFS Permissions| Access control
Encrypting File System (EFS)| File encryption
Windows Certificate Manager| Certificate and private-key management
"cipher" utility| EFS encryption and verification
PowerShell| SHA-256 hash generation and verification
Batch Scripting| EFS vault automation
File Explorer| File management, backup and restoration

---

## 5. Project Limitations

- Digital signatures were explained conceptually; a practical signing and verification exercise was not performed.
- The project was conducted in a controlled Windows 11 environment rather than a live clinic production network.

---

## 6. Conclusion

The Secure the Digital Clinic project demonstrated the practical application of the CIA Triad within the Epitome Clinic environment.

Confidentiality was addressed through user account management, access permissions, EFS encryption and recovery configuration. Integrity was demonstrated through SHA-256 hashing and file modification verification. Availability was addressed through backup creation, recovery planning and practical file restoration.

The additional EFS vault automation extended the confidentiality implementation by demonstrating how encryption tasks can be automated and verified using Windows batch scripting.

Together, these exercises demonstrate how fundamental cybersecurity controls can help protect sensitive clinic information and support secure digital operations.
