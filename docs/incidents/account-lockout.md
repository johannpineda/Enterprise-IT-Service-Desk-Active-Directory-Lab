# 🚨 Incident Report: Account Lockout

## Incident Summary

**Incident ID:** INC-001

**Priority:** P3

**Category:** Authentication

**Status:** Resolved

**Assigned To:** IT Support Analyst

---

## Issue Description

A user reported being unable to log into their workstation and received the following error:

> "Your account has been locked due to too many failed login attempts."

---

## Troubleshooting Process

### Step 1: Verify Account Status

Checked Active Directory Users and Computers (ADUC).

Result:

* Account was locked
* User account remained enabled

### Step 2: Review Event Logs

Reviewed:

```powershell
Event Viewer → Security Logs
```

Identified multiple failed authentication attempts.

### Step 3: Determine Source

Investigated:

* User workstation
* Mobile device
* Cached credentials

Root cause identified as an outdated password stored on a mapped network resource.

---

## Root Cause Analysis (RCA)

The user recently changed their password.

A legacy application continued attempting authentication using the previous password, triggering the domain lockout policy.

---

## Resolution

* Unlocked account in Active Directory
* Removed cached credentials
* Restarted affected application
* Verified successful authentication

---

## Validation

✅ User logged in successfully

✅ No additional lockouts observed

✅ Authentication logs confirmed success

---

## Lessons Learned

* Review cached credentials after password changes
* Monitor repeated authentication failures
* Educate users on updating stored passwords

---

## Skills Demonstrated

* Active Directory Administration
* Event Log Analysis
* Authentication Troubleshooting
* Incident Management
* Root Cause Analysis
