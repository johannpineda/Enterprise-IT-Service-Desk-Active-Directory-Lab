# 🚨 Incident Report: Shared Folder Access Denied

## Incident Summary

**Incident ID:** INC-002

**Priority:** P2

**Category:** Access Control

**Status:** Resolved

---

## Issue Description

Finance employee reported:

> "Access Denied"

when attempting to access:

```text
\\FILE01\Finance
```

---

## Investigation

### User Verification

Confirmed:

* User account active
* Successful domain authentication

### Group Membership Review

Executed:

```powershell
whoami /groups
```

Observed missing Finance security group membership.

### Permission Review

Verified NTFS and share permissions:

```text
GG_File_Finance_RW
```

User was not a member.

---

## Root Cause Analysis

User onboarding process was completed without adding the account to the Finance department security group.

As a result, RBAC permissions were not applied.

---

## Resolution

Added user to:

```text
GG_File_Finance_RW
```

Forced security token refresh:

```powershell
klist purge
```

User signed out and back in.

---

## Validation

✅ Access restored

✅ Folder permissions verified

✅ Ticket closed within SLA

---

## Skills Demonstrated

* RBAC Administration
* NTFS Permissions
* Access Control
* Active Directory Security Groups
* Incident Resolution
