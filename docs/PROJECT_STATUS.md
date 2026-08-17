# Project Status

## Validated Knowledge Base source

- XML files: 221
- SPL files: 800
- Invalid XML: 0
- Raw SPL records: 2,611
- Unique canonical SPL queries: 728
- Duplicates consolidated: 1,883
- Duplicate groups: 444

## v1.0.0 â€” GitHub Portable Edition

Status: READY_FOR_PORTABLE_KB_BUILD

Implemented:
- fully static application;
- no OpenAI/API dependency;
- local intelligent planner;
- observability relationship graph;
- persona selection/detection;
- dashboard purpose/templates;
- metric/domain/use-case coverage;
- diversified panel selection;
- confidence scoring;
- controlled SPL token adaptation;
- Simple XML export;
- portable Knowledge Base converter;
- public-repository security scan;
- GitHub release validator;
- one-click Windows launcher.

## Required before GitHub publication

1. Run `Prepare-PortableKnowledgeBase.ps1` against the validated 728-query catalog.
2. Review `reports\PortableKB_SecurityScan.csv`.
3. Run `Validate-GitHubRelease.ps1`.
4. Resolve any publication blockers.
5. Validate at least three generated dashboards in a real Splunk console.
6. Publish the portable repository.


## v1.0.0

- Metric-first UI implemented.
- Raw queries removed from public selection.
- ADX/KQL/base-search/data-table artifacts automatically classified as internal.
- Public KB audit added.


## v1.0.0 Runtime Compatibility

- Undefined inherited tokens are runtime blockers.
- Query selection is portability-aware.
- External macro/data-model dependencies are surfaced separately from blockers.
- XML export is blocked when unresolved source tokens remain.


## v1.0.0

- User-selected metrics are hard plan requirements.
- Dedicated metric-specific panel titles added.
- Add buttons stay in place and change to green Added without scrolling.


## v1.0.0

- Machine dashboards now default to Time + Host filters, eliminating irrelevant User warnings.
- Required metrics search globally for token-free alternatives when domain metadata is imperfect.
- Safe function tokens are resolved deterministically; field tokens are never guessed.
- Add-time fallback can swap a blocked SPL for a clean equivalent.


## v1.0.0

- Strict Metric Mode implemented.
- Explicit metrics now produce exactly one panel each and no filler recommendations.
- Required candidates must be runtime token-clean before being suggested.
- Blocked SPL is prevented from entering the canvas.


## v1.0.0

- Added portable resolver templates for Machine CPU, Memory, Disk and IOPS.
- Citrix ADC / NetScaler appliance queries are rejected for generic Machine metric resolution.
- Historical KB queries win only when dependency-free, filter-compatible and highly portable.


## v1.0.0 â€” Machine Health E2E closeout

Status:

- MACHINE_HEALTH_E2E_VALIDATED
- XML_VALID
- RUNTIME_PORTABLE
- SPLUNK_IMPORT_SUCCESSFUL
- EXPORT_SANITIZATION_AUTOMATED
- READY_FOR_NEXT_USE_CASE

The XML exporter now serializes only the parsed root `DocumentElement` and performs a final XML round-trip validation before download/copy.


## v1.0.0 â€” Citrix E2E validation phase

Status: READY_FOR_CITRIX_E2E_TEST

Validation scenario:
- Citrix
- User Sessions
- Machines
- Network
- ICA RTT
- Reconnects
- Logon Duration
- CPU
- Memory
- Latency

Expected: exactly six panels, owner-aware metric resolution, zero inherited-token blockers.


## v1.0.0 â€” Citrix E2E resolver completion

Status: READY_FOR_CITRIX_E2E_RETEST

Added portable resolver templates:
- ICA RTT
- Reconnects
- Logon Duration
- Network Latency

Added panel-scoped filter applicability.


## v1.0.0 â€” AI-first generation

Status: READY_FOR_APPLICATION_PERFORMANCE_AI_TEST

User interaction changed from manual metric selection to natural-language generation.

Expected Application Performance prompt result:

Domains:
- Applications

Metrics:
- CPU
- Memory
- Startup Duration
- Errors
- Crashes
- Input Delay

Expected panels: 6, automatically added to the canvas.


## v1.0.0 â€” semantic intent correction

Status: READY_FOR_NETWORK_LANGUAGE_RETEST

Regression prompt:

```text
create a dashboard to show the network performance of the machines
```

Expected interpretation:

- Technical focus: Network
- Scope entity: Machine
- Metrics: Latency, Jitter, Network Throughput, Retransmits
- No CPU
- No Memory
- No Disk
- No IOPS


## v1.0.0 â€” Browser & Web AI validation phase

Status: READY_FOR_BROWSER_WEB_AI_TEST

Test prompt:

```text
show me why our SaaS websites are slow and which web apps consume the most browser resources
```

Expected:
- Focus: Browser & Web
- Metrics: Page Load, Web Response Time, Errors, CPU, Memory
- 5 panels
- Automatically added
- No Machine Health metrics


## v1.0.0 â€” hybrid Manual + AI UX

Status: READY_FOR_HYBRID_UI_TEST

Requirements:
- Domains always visible.
- Metrics always visible.
- Manual metric selection is fully supported.
- AI Dashboard Assistant remains fully supported.
- Manual build and AI generation are separate actions.


## v1.0.0 â€” Browser/Web semantic regression fix

Status: READY_FOR_BROWSER_WEB_RETEST

Regression prompt:
`show me why our SaaS websites are slow and which web apps consume the most browser resources`

Expected:
- Browser & Web only
- Application scope allowed
- Page Load, Web Response Time, Errors, CPU, Memory
- No Startup Duration
- No Crashes
- No Input Delay
- Fresh Browser/Web AI title


## v1.0.0 â€” additive AI analytics

Status: READY_FOR_TOP_N_BROWSER_RETEST

Regression request:
`Include the top 5/10 browsed websites or URLs`

Expected:
- Preserve 5 Browser/Web baseline panels.
- Add Website Activity as a sixth panel.
- Respect the requested Top N value.
- No Application Performance metrics.


## v1.0.0 â€” Analytic Request Grammar

Status: READY_FOR_GENERIC_REQUEST_TESTS

New request classes:
- Top N / Bottom N ranking
- Highest / Lowest
- Above / Below thresholds
- Additive requested analytics
- Analytic-only requests

Regression examples:
- top 10 machines by CPU
- top 5 applications by memory
- users with highest ICA RTT
- machines with CPU above 80%
- users with ICA RTT above 200 ms


## v1.0.0 â€” Multi-request analytic parser

Status: READY_FOR_MULTI_REQUEST_RETEST

Regression prompt:

`Show me the top 5 applications by memory and show the users with the highest ICA RTT and only show machines with CPU above 80%`

Expected requested analytics: 3
Expected panels: 3
No random omission.


## v1.0.0 â€” comparison + time window phase

Status: READY_FOR_COMPARISON_TIME_TEST

Primary regression:
`Compare CPU and Memory for the top 10 machines over the last 24 hours`

Expected:
- One comparison panel
- Top 10 Machines: CPU vs Memory
- Time chip: Last 24 hours
- Splunk time picker default: -24h to now
- Runtime portable


## v1.0.0 â€” Trend + previous-period phase

Status: READY_FOR_TREND_PERIOD_TEST

Primary tests:
- `Show CPU trend for machines over the last 7 days`
- `Compare CPU for machines over the last 24 hours with the previous 24 hours`

Expected:
- Trend => line visualization
- Period comparison => Current / Previous / Change / Change %
- Runtime portable


## v1.0.0 â€” Advanced Analytics Bundle

Status: READY_FOR_ADVANCED_BATTERY

Primary validation prompts:
1. machines with CPU >80 and memory >75
2. applications CPU >20 and memory >500 MB
3. P95 ICA RTT by user
4. maximum CPU by machine as bar
5. machine CPU + memory + disk RCA
6. ICA RTT + machine CPU + network latency RCA
7. P95 network latency by target over last 24h as table


## v1.0.0 â€” RCA Runtime Hotfix

Status: READY_FOR_RCA_RETEST

Fixed:
- `$time.earliest$` / `$time.latest$` native token recognition
- False `Resolver mapping needed`
- False `Unavailable` RCA state
- Analytic-only requirement coverage

Expected RCA status:
- 100% requirement coverage
- Portable 100%
- Undefined source tokens: 0
- Add Suggested Panels enabled


## v1.0.0 â€” Network Retransmits

Status: READY_FOR_RETRANSMIT_RETEST

Fixed:
- zero retransmits no longer become an empty panel
- removed `isnotnull(NetTargetRetransmitCount)` suppression
- removed `Retransmits > 0` suppression
- dynamic ranking/RCA recipes are zero-aware
- default visualization changed to table for clear zero/status display


## v1.0.0 â€” AI Observability Analysis

Status: READY_FOR_BUNDLED_ANALYTICS_TEST

New:
- statistical anomaly detection
- selected-period dynamic baselines
- machine health score / severity
- SLO compliance
- telemetry coverage
- explainable RCA recommendations

Recommended validation can be done as one battery instead of one feature per release.


## v1.0.0 â€” Proactive Impact + Reporting

Status: READY_FOR_BUNDLED_VALIDATION

New:
- proactive machine risk
- user/application impact analysis
- executive summary panels
- technical RCA reporting panels
- natural-language dashboard layout
- 1/2/3-column Splunk XML row generation


## v1.0.0 â€” Smart Dashboard Bundle

Status: READY_FOR_BUNDLED_VALIDATION

New:
- automatic KPI generation
- observability scorecard
- problem prioritization
- persona-aware dashboard defaults
- contextual table drilldowns
- multi-page planning and per-page XML export

Roadmap remaining after this bundle:
- v0.14.x Release Hardening / Full Regression / Security / UX Freeze
- v1.0.0 GitHub Production Release / Full Portable Knowledge Base


## v1.0.0 â€” Reconnect Compatibility Hotfix

Status: READY_FOR_HELP_DESK_RETEST

Fixed:
- Average Reconnects empty panel
- Session Reconnects empty panel
- valid zero reconnects hidden
- reconnect source-version compatibility
- reconnect KPI aggregation method

Roadmap unchanged:
- v0.14.x Release Hardening
- v1.0.0 GitHub Production Release


## v1.0.0 â€” Adaptive Help Desk Reconnect Fallback

Status: READY_FOR_HELP_DESK_RETEST

Behavior:
- direct reconnect counter available -> true reconnect metrics
- direct counter unavailable -> SessionConnectionState fallback
- fallback reports disconnected-session health, not fake reconnect counts
- Help Desk no longer leaves the reconnect KPI as a version-warning-only tile

Roadmap unchanged:
- v0.14.x Release Hardening
- v1.0.0 GitHub Production Release


## v1.0.0 â€” Help Desk Metric Integrity

Status: READY_FOR_HELP_DESK_RETEST

Corrected:
- removed Reconnects from automatic Help Desk metrics
- removed disconnected-session fallback from reconnect metric
- Help Desk now defaults to ICA RTT / Logon Duration / Network Latency
- direct Reconnects remains optional and semantically strict
- valid direct zero reconnects remain supported

Roadmap unchanged:
- v0.14.x Release Hardening
- v1.0.0 GitHub Production Release


## v1.0.0 â€” Customer KPI Thresholds

Status: READY_FOR_CUSTOM_THRESHOLD_TEST

New:
- manual Warning / Critical thresholds
- Higher-is-worse / Lower-is-worse
- Average / Max / P95 aggregation
- custom KPI tile generation
- customer threshold overrides for RCA / risk / impact
- localStorage persistence
- JSON profile import/export

Roadmap unchanged:
- v0.14.x Release Hardening
- v1.0.0 GitHub Production Release


## v1.0.0 â€” Release Candidate / Hardening

Status: PRODUCTION_RELEASE_CREATED

Feature state:
- UX: FROZEN
- Major features: FROZEN
- New feature bundles remaining before v1.0: 0
- Release bundles remaining: 1

Remaining v1.0 work:
1. Stage the validated full portable Knowledge Base into the RC.
2. Run full RC validation/security scan against the complete catalog.
3. Build the clean public release tree.
4. Perform final real-Splunk smoke test.
5. Publish v1.0.0 GitHub Production Release.
