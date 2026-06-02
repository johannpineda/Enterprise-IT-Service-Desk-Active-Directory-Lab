# 🚨 Incident Report: Group Policy Failure

## Incident Summary

**Incident ID:** INC-003

**Priority:** P2

**Category:** Group Policy

**Status:** Resolved

---

## Issue Description

Users reported missing mapped drives and desktop restrictions.

Expected Group Policy settings were not being applied.

---

## Investigation

### Validate Policy Application

Executed:

```powershell
gpresult /r
```

Observed affected GPO was absent.

### Review GPO Scope

Checked:

* Security Filtering
* OU Placement
* Link Status

### Replication Check

Verified SYSVOL replication.

No replication issues found.

---

## Root Cause Analysis

Security filtering was incorrectly configured.

The affected user group lacked permission to apply the policy.

---

## Resolution

Modified Security Filtering:

```text
Authenticated Users
```

or appropriate department security group.

Forced update:

```powershell
gpupdate /force
```

---

## Validation

✅ Policy applied successfully

✅ Drive mappings restored

✅ Desktop restrictions enforced

---

## Skills Demonstrated

* Group Policy Management
* Active Directory Administration
* Troubleshooting Methodology
* Enterprise Desktop Support
