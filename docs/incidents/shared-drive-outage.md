# 🚨 Incident Report: Shared Drive Outage

## Incident Summary

**Incident ID:** INC-004

**Priority:** P1

**Category:** File Services

**Status:** Resolved

---

## Issue Description

Multiple users reported inability to access departmental network drives.

---

## Investigation

### Network Connectivity

Verified:

```powershell
ping FILE01
```

Successful.

### Share Availability

Attempted:

```text
\\FILE01\Finance
```

Share unavailable.

### Service Validation

Checked:

```powershell
Get-Service LanmanServer
```

Service not running.

---

## Root Cause Analysis

The Server service unexpectedly stopped following a maintenance reboot.

Network shares became unavailable.

---

## Resolution

Restarted service:

```powershell
Start-Service LanmanServer
```

Validated share accessibility.

---

## Validation

✅ Shares restored

✅ User access verified

✅ No data loss

---

## Preventative Actions

* Implement service monitoring
* Configure alerting
* Review startup dependencies

---

## Skills Demonstrated

* Windows Server Administration
* File Services
* Service Management
* Incident Response
* Root Cause Analysis
