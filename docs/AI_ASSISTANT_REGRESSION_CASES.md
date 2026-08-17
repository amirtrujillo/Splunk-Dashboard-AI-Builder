# AI Dashboard Assistant — Natural Language Regression Matrix

These cases protect the semantic behavior of the AI-first workflow.

The core rule is:

```text
technical focus != entity scope
```

A noun such as `machines`, `users`, or `applications` can describe the scope of a request without taking ownership of the dashboard.

## Regression cases

### REG-001

**Prompt**

> create a dashboard to show the network performance of the machines

**Expected focus:** `Network`  
**Expected scope:** `Machine`  
**Must include:** `Latency, Jitter, Network Throughput, Retransmits`  
**Must not include:** `CPU, Memory, Disk, IOPS`


### REG-002

**Prompt**

> I need to understand why our applications are slow, use too many resources, take too long to launch, or crash

**Expected focus:** `Applications`  
**Expected scope:** `none`  
**Must include:** `CPU, Memory, Startup Duration, Errors, Crashes, Input Delay`  
**Must not include:** `Disk, IOPS, ICA RTT`


### REG-003

**Prompt**

> show me machine health and resource saturation across our VDAs

**Expected focus:** `Machines`  
**Expected scope:** `Machine`  
**Must include:** `CPU, Memory, Disk, IOPS`  
**Must not include:** `Page Load, Web Response Time`


### REG-004

**Prompt**

> build an end-to-end Citrix RCA dashboard across user sessions, machines and network

**Expected focus:** `Citrix`  
**Expected scope:** `Machine, Session`  
**Must include:** `ICA RTT, Reconnects, Logon Duration, CPU, Memory, Latency`  
**Must not include:** `none`


### REG-005

**Prompt**

> show me why our SaaS websites are slow and which web apps consume the most browser resources

**Expected focus:** `Browser & Web`  
**Expected scope:** `Application`  
**Must include:** `Page Load, Web Response Time, Errors, CPU, Memory`  
**Must not include:** `Disk, IOPS, ICA RTT`


### REG-006

**Prompt**

> browser performance for users accessing our web applications

**Expected focus:** `Browser & Web`  
**Expected scope:** `User, Application`  
**Must include:** `Page Load, Web Response Time, Errors, CPU, Memory`  
**Must not include:** `Machine Health, IOPS`
