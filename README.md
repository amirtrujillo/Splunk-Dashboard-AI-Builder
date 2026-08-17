# Splunk Custom Dashboard AI Builder

A portable, knowledge-driven tool for creating custom Splunk dashboards from a curated observability SPL library.

## End-user experience

The public GitHub release is designed to require no external AI service and no maintainer source library.

```text
Download / clone repository
        |
        v
Open Start-SplunkDashboardAIBuilder.cmd
        |
        v
Describe or select what the dashboard should show
        |
        v
Local Intelligent Planner
        |
        v
Bundled Splunk Knowledge Base
        |
        v
Select / review panels
        |
        v
Export Splunk Simple XML
        |
        v
Import into Splunk
```

## No API required

The public edition does not require:
- an OpenAI API key
- a ChatGPT subscription
- Python
- Node.js
- IIS
- a database
- `[maintainer-source-library]`
- access to the repository maintainer's environment

All dashboard planning is performed locally in the browser against the bundled Knowledge Base.

## Knowledge Base

The validated source build currently contains:

```text
Raw SPL records        : 2,611
Unique SPL queries     : 728
Duplicates consolidated: 1,883
Duplicate groups       : 444
Invalid XML            : 0
```

Before the public GitHub release, the canonical Knowledge Base is converted into a portable/sanitized edition that preserves the SPL but removes private local source paths.

## For end users

### Windows

Double-click:

```text
Start-SplunkDashboardAIBuilder.cmd
```

or run:

```powershell
.\Start-SplunkDashboardAIBuilder.ps1
```

The application opens in the default browser.

### Direct browser use

The application is static. `app/index.html` may also be opened directly.

## Planner capabilities

The local planner understands:
- Citrix
- Machines
- Applications
- User Sessions
- Browser & Web
- Network
- Security
- troubleshooting workflows
- health dashboards
- user-experience dashboards
- capacity planning
- common observability symptoms
- persona-specific layouts

It selects existing Knowledge Base queries rather than inventing SPL from scratch.

## Dashboard output

The current production output target is:

```text
Splunk Classic Simple XML
```

The exported XML can be reviewed and imported into Splunk.

## Repository maintainers

To generate the portable Knowledge Base from the validated internal catalog:

```powershell
.\Prepare-PortableKnowledgeBase.ps1
```

To validate the repository before publication:

```powershell
.\Validate-GitHubRelease.ps1
```

Publication should proceed only after the security scan is reviewed and the validation status is acceptable.

## Important

Some SPL queries may depend on Splunk macros, data models, lookups, saved searches, indexes, or sourcetypes that must exist in the target Splunk environment. The UI surfaces these dependencies so users can review them before importing a dashboard.


## v1.0.0 UI simplification

- Removed the visible KPI summary strip from the main workspace for a cleaner end-user experience.
- Simplified Knowledge Base tiles so they show only the query title plus friendly chips for metrics, contexts, and dependencies.
- Removed the verbose query metadata line and SPL preview from Knowledge Base tiles to reduce confusion.


## v1.0.0 Knowledge Base migration and metric scoping

- The launcher detects a sample/minimal catalog and attempts to migrate the previously generated full portable Knowledge Base automatically.
- `Migrate-PortableKnowledgeBase.ps1` can copy the validated portable KB from v0.3.1 or convert the v0.2.1 catalog.
- Knowledge filters are now domain-aware. Selecting `Machines` refreshes the Metric selector to show every machine-related metric present in the full Knowledge Base (for example CPU, Memory, Disk, IOPS, GPU and other detected metrics).


## v1.0.0 Knowledge Base and metric selector fix

- Fixed the portable Knowledge Base migrator so it is valid Windows PowerShell instead of containing literal escaped newlines.
- The launcher now refuses to open with the 4-query sample catalog. It must load the full portable Knowledge Base first.
- Added a curated per-domain metric taxonomy. Machines now exposes CPU, Memory, Disk, IOPS, GPU, Network Throughput, Latency, Load Index, Availability, and Duration plus any additional metrics discovered in the Knowledge Base.
- Metric filtering uses both semantic KB tags and SPL/title aliases, improving retrieval even when older query metadata did not explicitly tag a metric.


## v1.0.0 friendly display names

The user interface now separates internal Knowledge Base query names from end-user display names. Internal prefixes, numeric IDs, underscores, and dashboard tokens are removed from visible titles while the original title remains available only as trace metadata. Examples:

- `SPL-00664_deployment_clients_within_phone_home_ratio_threshold` Ã¢â€ â€™ `Deployment Clients Within Phone Home Ratio Threshold`
- `SPL-00670_deployment_clients_by_machine_type` Ã¢â€ â€™ `Deployment Clients by Machine Type`
- `SPL-00683_human_user_audit_activity` Ã¢â€ â€™ `Human User Audit Activity`
- `$ModeHigher$ input delay per host (top 10)` Ã¢â€ â€™ `Input Delay per Host (Top 10)`


## v1.0.0 Ã¢â‚¬â€ Metric-first public experience

The public interface no longer exposes raw Knowledge Base query names.

Users select:
1. domain;
2. metrics;
3. dashboard filters;
4. optional natural-language instructions.

The planner selects SPL internally.

Queries identified as implementation artifacts are hidden from public panel selection, including:
- ADX/KQL artifacts
- base searches
- generic search helpers
- repeated-panel/data-table artifacts
- Splunk deployment/license administration searches

Use `Audit-PublicKnowledgeBase.ps1` to generate `reports\PublicKB_Audit.csv`.


### Metric coverage validation

At startup the repository can generate:

- `reports/PublicKB_Audit.csv` Ã¢â‚¬â€ queries classified as public panel candidates or internal/hidden.
- `reports/PublicKB_MetricCoverage.csv` Ã¢â‚¬â€ supporting-query count for each public metric/domain combination.

The UI only displays metric/domain combinations with at least one valid public-panel SPL behind them.


## v1.0.0 Ã¢â‚¬â€ resilient Knowledge Base discovery

The launcher no longer depends on exact prior version folder names.

If the bundled catalog is incomplete, it automatically:

1. recursively searches the parent `Splunk-Dashboard-AI-Builder` tree for every `splunk_query_catalog.json`;
2. counts the queries in each catalog;
3. selects the most complete catalog;
4. applies the current portable/public curation layer;
5. if no complete catalog exists, rebuilds the Knowledge Base from `[maintainer-source-library]` when that source library is available.

Optional overrides:

```powershell
.\Start-SplunkDashboardAIBuilder.ps1 -KnowledgeBaseSource "C:\path\to\catalog-or-builder-folder"
```

or:

```powershell
.\Start-SplunkDashboardAIBuilder.ps1 -SourceLibraryRoot "C:\path\to\source-library"
```


## v1.0.0 Ã¢â‚¬â€ metric visibility fix

This release fixes a case where selecting a domain could result in an empty Metrics section.

The Knowledge Base now separates:
- `panel` queries Ã¢â‚¬â€ preferred dashboard panel sources;
- `internal` queries Ã¢â‚¬â€ hidden from the UI but allowed to support metric discovery/planning;
- `excluded` queries Ã¢â‚¬â€ ADX/KQL and Splunk deployment/license administration artifacts that are never used.

Metric visibility is now based on the complete planning catalog rather than only public panel titles. If older Knowledge Base metadata cannot prove support for a domain metric, the canonical domain metric taxonomy remains visible instead of rendering an empty selector.


## v1.0.0 Ã¢â‚¬â€ Splunk Runtime Compatibility

A generated dashboard is now evaluated in two separate stages:

1. **XML structure validity**
2. **Runtime portability**

The planner prefers queries with:
- zero inherited dashboard tokens;
- fewer macros/data-model dependencies;
- direct index/sourcetype searches when comparable;
- higher portability scores.

The export button is blocked when an SPL still contains source-dashboard tokens that the generated dashboard does not define.

Common optional source filter fragments such as `SearchFilter`, `FieldFilter`, `FilterString`, and `SearchString` may be removed automatically when safe. Field names, group-by tokens, aggregation-function tokens, and drilldown tokens are never invented.

Run:

```powershell
.\Audit-KnowledgeBasePortability.ps1
```

to generate:

```text
reports\KnowledgeBase_Portability.csv
```

The external validator now reports one of:

```text
XML_VALID_RUNTIME_BLOCKED
XML_VALID_READY_WITH_DEPENDENCIES
XML_VALID_RUNTIME_PORTABLE
```


## v1.0.0 Ã¢â‚¬â€ required metric panels and multi-select UX

- Metrics explicitly selected by the user are now hard requirements.
- The planner creates a dedicated panel candidate for each selected metric whenever the Knowledge Base contains a matching search.
- Selected metrics are evaluated before metrics inferred from the natural-language request.
- Metric panels receive simple names such as `Machine CPU`, `Machine Memory`, `Machine Disk`, and `Machine IOPS`.
- Adding a panel no longer scrolls the browser to the Dashboard Canvas.
- The `Add` button changes to green `Added` and is disabled, allowing users to continue selecting panels from the same plan.
- `Add Suggested Panels` marks all recommendation buttons as `Added`.


## v1.0.0 Ã¢â‚¬â€ context-aware filters and safe runtime repair

### Domain-aware default filters

The builder now adjusts default filters by domain:

- Machines Ã¢â€ â€™ Time + Host
- Citrix Ã¢â€ â€™ Time + Host + User + Session
- Applications Ã¢â€ â€™ Time + Host + User + Application
- User Sessions Ã¢â€ â€™ Time + Host + User + Session
- Browser & Web Ã¢â€ â€™ Time + Host + User + Application
- Network Ã¢â€ â€™ Time + Host
- Security Ã¢â€ â€™ Time + Host + User + Application

Users can still change these filters manually after the preset is applied.

### Required-metric query selection

For each required metric, candidate selection now searches in tiers:

1. selected-domain candidates with no inherited tokens and acceptable portability;
2. global KB candidates with matching metric and machine/application/session entity context;
3. token-free candidates regardless of historical domain classification;
4. tokenized candidates only as a last resort.

This compensates for imperfect historical dashboard classification.

### Safe inherited-token repair

Function-selection tokens such as `Panel31Function1` are resolved deterministically using the requested metric:

- performance metrics Ã¢â€ â€™ `avg`
- count/event metrics Ã¢â€ â€™ `count`

Field-selection tokens such as `Panel32Field1` are **not invented**. The planner first looks for a clean alternative SPL. If no safe alternative exists, the panel remains blocked rather than guessing a field name.

### Add-time fallback

When a planned required-metric query still contains unresolved inherited tokens, the Add action performs one final search for a clean Knowledge Base alternative before the panel enters the canvas.


## v1.0.0 Ã¢â‚¬â€ strict metric mode

When one or more metrics are explicitly selected in the UI, the planner enters **Strict Metric Mode**:

- exactly one suggested panel is created per selected metric;
- no AI-inferred extra metrics are added;
- no troubleshooting filler panels are added;
- no cross-domain suggestions are added unless the selected query explicitly belongs to the selected domain/context;
- a required metric query must become token-clean after safe runtime repair;
- queries with unresolved inherited tokens are rejected before they enter the plan/canvas;
- metric buttons are shown only when at least one runtime-portable SPL exists for that metric/domain combination.

Example:

```text
Domain: Machines
Metrics: CPU, Memory, Disk, IOPS
```

produces only:

```text
Machine CPU
Machine Memory
Machine Disk
Machine IOPS
```

The natural-language assistant may still influence titles, purpose and visualization, but it cannot silently add extra panels when explicit metrics were selected.


## v1.0.0 Ã¢â‚¬â€ metric catalog decoupled from query portability

Metric visibility is now controlled exclusively by the canonical domain taxonomy.

For example, `Machines` always exposes:

- CPU
- Memory
- Disk
- Disk Free Space
- IOPS
- Disk Latency
- GPU
- Network Throughput
- Latency
- Availability
- Boot Duration
- Load Index

The Knowledge Base no longer decides whether a metric appears in the selector.

The SPL resolver runs only after a metric is selected and searches:

1. selected domain/context;
2. compatible entity semantics;
3. clean global exact-metric matches.

If no clean mapping exists yet, the metric remains visible and the plan shows `Resolver mapping needed`. This is a resolver/data-quality issue, not a reason to remove the metric from the public product.


## v1.0.0 Ã¢â‚¬â€ token-aware semantic resolver

This release fixes false-positive mappings found during Machine Health testing.

### XML token defaults

The source parser now extracts default values from Splunk Simple XML inputs and stores the relevant defaults beside each canonical query. This lets the runtime resolve source-dashboard field/function tokens from the original dashboard definition instead of guessing.

### Machine metric semantic validation

The resolver now applies positive and negative evidence before considering portability.

Examples:
- Disk rejects `Data_Storage Volume Consumption`, license/ingestion searches, and `SumBytes/TotalBytes` data-volume calculations.
- Machine Memory rejects `makeresults`, `MultiSelectToken`, process-performance, working-set/private-bytes helper searches.
- IOPS requires explicit IOPS/read-write operation evidence.
- CPU requires CPU/processor evidence and rejects unrelated helper/storage searches.

Resolution order is:

```text
semantic correctness
Ã¢â€ â€™ selected domain/entity relevance
Ã¢â€ â€™ filter compatibility
Ã¢â€ â€™ runtime portability
Ã¢â€ â€™ dependency count
Ã¢â€ â€™ general query quality
```

### One-time development enrichment

Older 728-query catalogs do not contain XML token defaults. During development, v1.0.0 automatically rebuilds the Knowledge Base once from `[maintainer-source-library]` to add this metadata.

The final GitHub repository will ship with the enriched portable Knowledge Base, so public users will not need the source library.


## v1.0.0 Ã¢â‚¬â€ portable resolver templates for core Machine metrics

The resolver now includes deterministic, dependency-free fallback SPL for:

- Machine CPU
- Machine Memory
- Machine Disk
- Machine IOPS

The Knowledge Base still wins when its candidate is semantically correct, filter-compatible, dependency-free and at least 85% portable. Otherwise the public Builder uses a controlled `Portable Resolver` template.

This prevents environment-specific searches such as Citrix ADC / NetScaler appliance performance, macros or data models from being used to represent generic endpoint/VDA Machine metrics.

Resolver templates are public repository assets:

```text
knowledge-base/resolver_templates.json
app/resolver_templates.js
```

Templates are marked `newQueryRequired=true` in the dashboard plan, preserving provenance and following the project rule that controlled SPL may be created when no suitable portable base query exists.


## v1.0.0 Ã¢â‚¬â€ Splunk-ready XML export

Machine Health completed the first real end-to-end Splunk validation:

```text
XML STRUCTURE: PASSED
RUNTIME PORTABILITY: PORTABLE
RESULT: XML_VALID_RUNTIME_PORTABLE
REAL SPLUNK IMPORT: PASSED
```

During the first import, Splunk Source Editor exposed an export hygiene issue:

```text
Text data outside of root node
```

The successful manual workaround extracted only `DocumentElement.OuterXml`. v1.0.0 now performs the equivalent operation automatically in the browser.

### Export XML

Before download, the Builder now:

1. removes BOM / invisible zero-width characters;
2. parses the generated XML with `DOMParser`;
3. requires exactly one Splunk Classic `<form>` or `<dashboard>` root;
4. serializes only `documentElement`;
5. round-trip parses the serialized result;
6. blocks export if the cleaned XML is not well formed;
7. downloads UTF-8 XML without adding diagnostic text outside the root node.

### Copy XML for Splunk

The UI now also includes:

```text
Copy XML for Splunk
```

This copies the same sanitized XML directly to the clipboard. The Splunk workflow becomes:

```text
Builder Ã¢â€ â€™ Copy XML for Splunk
Splunk Classic Ã¢â€ â€™ Edit Ã¢â€ â€™ Source
Ctrl+A Ã¢â€ â€™ Ctrl+V Ã¢â€ â€™ Save
```

No PowerShell cleanup step is required.

### Milestone

```text
MACHINE_HEALTH_E2E_VALIDATED
XML_VALID
RUNTIME_PORTABLE
SPLUNK_IMPORT_SUCCESSFUL
EXPORT_SANITIZATION_AUTOMATED
READY_FOR_NEXT_USE_CASE
```


## v1.0.0 Ã¢â‚¬â€ multi-domain end-to-end resolver

This release starts the Citrix end-to-end troubleshooting milestone.

When several domains are selected, each metric now has a technical owner. Examples:

```text
ICA RTT          -> User Sessions / Citrix
Reconnects       -> User Sessions / Citrix
Logon Duration   -> User Sessions / Citrix
CPU              -> Machines
Memory           -> Machines
Latency          -> Network
```

Metric ownership affects:

- semantic query validation;
- candidate ranking;
- resolver-template selection;
- professional panel titles;
- portability fallback.

This prevents a Machine CPU/Memory metric from being implemented with a session/application query simply because multiple domains were selected, and prevents generic Network Latency from silently becoming ICA RTT.

Machine CPU and Memory can still use the dependency-free portable resolver templates even inside a multi-domain RCA dashboard.

### End-to-end validation scenario

```text
Domains
- Citrix
- User Sessions
- Machines
- Network

Metrics
- ICA RTT
- Reconnects
- Logon Duration
- CPU
- Memory
- Latency

Prompt
Create an end-to-end Citrix troubleshooting dashboard to identify whether poor user experience originates in the session, VDA/machine resources, or network path.
```

Strict Metric Mode must produce exactly six requested panels and no unrelated filler panels.


## v1.0.0 Ã¢â‚¬â€ Citrix E2E portable resolver completion

The first v0.6.0 test correctly assigned CPU and Memory to Machines, but revealed unresolved mappings for Logon Duration, Reconnects and Network Latency.

v1.0.0 adds dependency-free resolver templates for those metrics and a direct portable ICA RTT resolver.

Verified source mappings:

```text
ICA RTT
  uberAgent:Session:SessionDetail
  SessionRoundTripTimeMs

Reconnects
  uberAgent:Session:SessionDetail
  CtxAutoClientReconnectCount

Logon Duration
  uberAgent:Logon:LogonDetail
  TotalLogonTimeMs

Network Latency
  uberAgent:Process:NetworkTargetPerformance
  NetTargetSendLatencyMs
```

### Panel-scoped filters

A multi-domain dashboard may expose Time, Host, User and Session globally, but every panel now declares the subset it can actually use.

```text
Machine CPU / Memory
  time + host

Session ICA RTT / Reconnects / Logon
  time + host + user + session

Network Latency
  time + host + user
```

Non-applicable filters no longer reduce portability or generate false review warnings.


## v1.0.0 Ã¢â‚¬â€ AI-first dashboard generation

The public workflow no longer requires domain or metric selection.

The primary workflow is now:

```text
Human idea
    Ã¢â€ â€œ
AI Dashboard Assistant
    Ã¢â€ â€œ
Intent / use-case detection
    Ã¢â€ â€œ
Automatic domain selection
    Ã¢â€ â€œ
Automatic metric selection
    Ã¢â€ â€œ
Metric ownership
    Ã¢â€ â€œ
Portable resolver / Knowledge Base
    Ã¢â€ â€œ
Automatic panel creation
    Ã¢â€ â€œ
Runtime validation
    Ã¢â€ â€œ
Splunk-ready dashboard
```

The `Generate Dashboard` button performs the complete flow. Domain and metric controls remain available only under `Manual overrides (optional)`.

### Built-in AI blueprints

v1.0.0 includes initial local blueprints for:

- Citrix End-to-End Troubleshooting
- Application Performance & Reliability
- Machine Health & Resource Performance
- Browser & Web Experience
- Network Performance & Connectivity
- Security & Application Control

Blueprints are not fixed dashboards. They provide a baseline interpretation of a natural-language goal. Explicit concepts and metrics in the user description are merged into the inferred intent.

### Application Performance portable resolvers

The third E2E validation scenario is Application Performance. Portable resolver templates were added for:

- CPU
- Memory
- Startup Duration
- Errors
- Crashes
- Input Delay

This allows a user to type a request such as:

```text
I need a dashboard to understand why our applications are slow, consume too many
resources, take too long to launch, become unresponsive, or crash.
```

and generate the dashboard without manually selecting `Applications` or any metrics.


## v1.0.0 Ã¢â‚¬â€ semantic focus vs entity scope

The v0.7.0 AI-first workflow exposed an important intent-resolution issue.

Example:

```text
create a dashboard to show the network performance of the machines
```

Previously the words `performance` + `machines` could select the Machine Health blueprint and generate CPU, Memory, Disk and IOPS even though the user's technical focus was Network.

v1.0.0 separates two concepts:

```text
Technical focus: Network
Entity scope:    Machine
```

The resulting dashboard is therefore:

```text
Title: Machine Network Performance
Domain: Network
Entity: Machine

Metrics:
- Latency
- Jitter
- Network Throughput
- Retransmits
```

Machine is used as a dimension/filter scope and does not become Machine Health unless the user explicitly asks for machine resource/health performance.

### Explicit multidomain requests remain supported

Descriptions containing phrases such as `end-to-end`, `root cause`, `RCA`, or explicit session/machine/network paths can still generate multidomain dashboards.

### Network portable resolvers

v1.0.0 includes direct resolver templates for:

- Network Latency (`NetTargetSendLatencyMs`)
- Network Jitter (`NetTargetSendJitterMs`)
- Network Throughput (`NetTargetSendKBPS` + `NetTargetReceiveKBPS`)
- Network Retransmits (`NetTargetRetransmitCount`)

All use `uberAgent:Process:NetworkTargetPerformance` and require no macros or data models.


## v1.0.0 Ã¢â‚¬â€ Browser & Web AI generation + intent regression matrix

The next AI-first use case is Browser & Web Experience.

A human request such as:

```text
show me why our SaaS websites are slow and which web apps consume the most browser resources
```

is expected to resolve automatically to:

```text
Technical focus: Browser & Web

Metrics:
- Page Load
- Web Response Time
- Errors
- CPU
- Memory
```

### Portable browser/web resolvers

Direct resolver templates now use current uberAgent telemetry:

```text
uberAgent:Application:BrowserWebRequests2
  PageLoadTotalDurationMs
  WebRequestDurationMs
  HttpStatusCount4xx
  HttpStatusCount5xx

uberAgent:Application:BrowserPerformance
  CPUPercent
  MemoryMB
  TabUrl
```

No data models or macros are required.

### Natural-language regression matrix

The repository now includes:

```text
tests/natural_language_regression_cases.json
docs/AI_ASSISTANT_REGRESSION_CASES.md
```

These cases document semantic behaviors that must not regress as the Assistant evolves, including the already validated rule:

```text
"network performance of the machines"

Technical focus = Network
Entity scope    = Machine
```


## v1.0.0 Ã¢â‚¬â€ equal Manual and AI workflows

The public UI now exposes both dashboard creation methods at all times.

### Manual mode

```text
Select Domain
    Ã¢â€ â€œ
Select Metrics
    Ã¢â€ â€œ
Build from Selected Metrics
    Ã¢â€ â€œ
Resolver / Knowledge Base
    Ã¢â€ â€œ
Dashboard
```

Domains and metrics are no longer hidden inside an advanced/optional section.

### AI mode

```text
Describe your idea
    Ã¢â€ â€œ
Generate Dashboard
    Ã¢â€ â€œ
Semantic intent detection
    Ã¢â€ â€œ
Automatic domains + metrics
    Ã¢â€ â€œ
Dashboard
```

The UI guidance at the top now states:

> Choose the metrics you want to include in your custom dashboard, or describe your main goal to the AI Dashboard Assistant and let it generate the dashboard automatically.

The two workflows are intentionally equal. AI mode does not remove the user's ability to manually choose every metric.


## v1.0.0 Ã¢â‚¬â€ semantic phrase ownership

This release fixes a natural-language ambiguity discovered with:

```text
show me why our SaaS websites are slow and which web apps consume the most browser resources
```

The previous Assistant allowed the generic `Applications` interpretation of `web apps` to compete with the intended `Browser & Web` focus.

v1.0.0 introduces semantic phrase ownership:

```text
web app / web apps
SaaS app / SaaS apps
website / websites
browser resources
```

When the technical focus is Browser & Web, those phrases no longer activate the Applications domain.

For a focused request, the Assistant now uses:

```text
explicit technical focus
        Ã¢â€ â€œ
authoritative domain
        Ã¢â€ â€œ
domain-specific metric baseline
        Ã¢â€ â€œ
entity scope
```

Expected result for the regression prompt:

```text
Title: Browser & Web Experience
Focus: Browser & Web
Scope: Application

Metrics:
- Page Load
- Web Response Time
- Errors
- CPU
- Memory
```

It must not generate Startup Duration, Crashes, Input Delay, or an Applications domain.

Every new AI request also recalculates the dashboard title unless the user manually edited the title field.


## v1.0.0 Ã¢â‚¬â€ intent modifiers and requested analytics

The AI Dashboard Assistant previously understood the dashboard topic but ignored additive analytical instructions.

Example:

```text
show me why our SaaS websites are slow and which web apps consume the most browser resources.
Include the top 5 browsed websites or URLs.
```

v1.0.0 separates:

```text
Core dashboard intent
        +
Requested analytics / modifiers
```

The example above now generates the standard Browser & Web performance panels plus:

```text
Top 5 Websites by Web Activity
```

### Dynamic Top N

The Assistant parses `top N` dynamically. Supported values are clamped to 1Ã¢â‚¬â€œ50.

Examples:

```text
top 5 browsed websites
top 10 most visited sites
top 20 URLs
```

The generated SPL updates the final `head N` automatically.

### Website Activity

`Website Activity` is also available in the manual metric selector. Its portable resolver uses:

```text
uberAgent:Application:BrowserWebRequests2
TabHost
```

and ranks websites by the number of observed web request events.

The panel title is intentionally `Top N Websites by Web Activity` rather than claiming a unique-user or visit count that the query does not compute.


## v1.0.0 Ã¢â‚¬â€ Analytic Request Grammar

The AI Dashboard Assistant now understands analytical instructions beyond the base dashboard blueprint.

### Rankings

Examples:

```text
Include the top 10 machines by CPU.
Show me the top 5 applications by memory.
Show the users with the highest ICA RTT.
Include the bottom 5 network targets by throughput.
```

Supported ranking entities include:

- Machines
- Applications
- Users
- Sessions
- Websites
- Network Targets

### Threshold requests

Examples:

```text
Only show machines with CPU above 80%.
Add users with ICA RTT above 200 ms.
Show applications with memory over 1 GB.
```

Threshold requests generate dedicated dependency-free SPL panels.

### Additive vs standalone intent

The Assistant distinguishes:

```text
"include / also add / plus"
    -> preserve the base dashboard and add the analytic panel

"show me the top 5 applications by memory"
    -> analytic-only request; no unrelated baseline panels
```

### Portable analytic recipes

Requested ranking/threshold panels are built dynamically from the same validated telemetry sources already used by the portable resolver layer.

Initial combinations cover:

- Machine CPU, Memory, Disk, IOPS and network performance
- Application CPU, Memory, Startup Duration, Input Delay, Errors and Crashes
- User / Session ICA RTT, Logon Duration and Reconnects
- Website Page Load, Response Time, Errors, CPU, Memory and Activity
- Network Target Latency, Jitter, Throughput and Retransmits

Generated panels are labeled `AI Request` in the Canvas and remain dependency-free.


## v1.0.0 Ã¢â‚¬â€ multi-request analytics

v0.8.0 could understand ranking and threshold requests individually, but a single message containing several analytics could lose one because the parser returned only one ranking and one threshold.

v1.0.0 introduces a multi-request parser.

Example:

```text
Show me the top 5 applications by memory
and show the users with the highest ICA RTT
and only show machines with CPU above 80%.
```

The Assistant now splits the request into semantic clauses and produces three independent requested analytics:

```text
1. Top 5 Applications by Memory
2. Top 10 Users by ICA RTT
3. Machines with CPU above 80%
```

### Clause parsing

The Assistant recognizes separators such as:

```text
and
also
add
include
commas
semicolons
new lines
```

Each clause is parsed independently, normalized, deduplicated, and preserved in request order.

### Deterministic panel count

Every successfully parsed analytic request maps to exactly one requested panel. The plan displays the number of requested analytics so missing clauses are immediately visible.

### Analytic-only vs dashboard + analytics

A message composed only of rankings/thresholds generates only those requested panels.

A broad dashboard request plus additive clauses keeps its baseline dashboard and appends every requested analytic.


## v1.0.0 Ã¢â‚¬â€ comparisons and natural-language time windows

The AI Dashboard Assistant now understands comparison requests and dashboard time windows.

### Metric comparisons

Examples:

```text
Compare CPU and Memory for the top 10 machines.
Top 10 machines by CPU and compare memory for the same machines.
Compare latency and jitter for the top 5 network targets.
```

Supported portable same-source comparisons initially include:

- Machine CPU vs Memory
- Application CPU vs Memory
- Website CPU vs Memory
- Network Target Latency vs Jitter
- Other metric pairs when both use the same validated telemetry source

The primary metric determines the Top N ranking, and the comparison panel displays both values for the same entities.

### Time windows

Natural-language periods are translated into Splunk Classic time-picker defaults.

Examples:

```text
last 30 minutes  -> -30m to now
last 2 hours     -> -2h to now
last 24 hours    -> -24h to now
last 7 days      -> -7d to now
today            -> @d to now
yesterday        -> -1d@d to @d
```

The generated dashboard still exposes the normal Splunk Time Range input, so the user may change the period after import.

### Example

```text
Compare CPU and Memory for the top 10 machines over the last 24 hours.
```

generates:

```text
Requested analytic:
Top 10 Machines: CPU vs Memory

Time:
Last 24 hours
```

with the dashboard's default Splunk time picker set to the requested period.


## v1.0.0 Ã¢â‚¬â€ trend analysis and previous-period comparison

The AI Dashboard Assistant now understands two additional analytical intents.

### Trend analysis

Examples:

```text
Show CPU trend for machines over the last 7 days.
Show memory trend for the top 10 machines during the last 24 hours.
```

Trend requests create line charts and keep only the top entities for readability.

### Previous-period comparison

Examples:

```text
Compare CPU for machines over the last 24 hours with the previous 24 hours.
Compare latency for network targets during the last 7 days versus the previous 7 days.
```

The generated panel calculates:

```text
Current
Previous
Change
Change (%)
```

for the same entity.

Supported relative windows include minutes, hours, days and weeks.

### Splunk time picker

For trend requests, the dashboard time picker defaults to the requested period.

For current-vs-previous requests, the visible time picker defaults to the current period while the comparison search automatically queries the matching prior period internally.


## v1.0.0 Ã¢â‚¬â€ Advanced Analytics Bundle

This release deliberately groups several AI capabilities into one validation cycle.

### 1. Multiple AND conditions

Examples:

```text
Show machines with CPU above 80% and memory above 75%.
Show applications with CPU above 20% and memory above 500 MB.
```

When all requested metrics share a validated telemetry source, the Assistant builds one filtered multi-metric table.

### 2. Aggregation language

Supported requests include:

```text
average / avg
maximum / max
minimum / min
P95
P99
sum / total
count
```

Examples:

```text
Show P95 ICA RTT by user.
Show maximum CPU by machine.
Show P95 network latency by network target.
```

### 3. Group-by / summary analytics

Natural phrases such as:

```text
by user
by machine
by application
by session
by website
by network target
```

generate a grouped summary panel.

### 4. Visualization requests

The user can explicitly request:

```text
as a table
as a bar chart
as a line chart
as a single value
```

The requested visualization is applied to AI-generated panels when compatible.

### 5. RCA / correlation

Machine-level telemetry can now be correlated across multiple portable sources.

Examples:

```text
Show machines with high CPU and determine whether memory or disk is also contributing.
```

generates a resource RCA table combining CPU, Memory and Disk.

```text
Find users with high ICA RTT and correlate it with machine CPU and network latency.
```

generates a cross-source RCA table by Machine combining:

- ICA RTT
- Machine CPU
- Network Latency

The table also includes a `PotentialContributor` field based on documented/default observability thresholds.

### 6. Existing capabilities preserved

v1.0.0 includes all previously validated features:

- Manual metric selection
- AI-first dashboard generation
- Semantic focus vs entity scope
- Multi-request prompts
- Top / Bottom N
- Highest / Lowest
- Thresholds
- Website activity
- Comparisons
- Natural-language time windows
- Trends
- Current vs previous period
- Splunk-ready XML export


## v1.0.0 Ã¢â‚¬â€ RCA runtime portability hotfix

This release fixes a runtime validation issue found during the first live RCA test.

The RCA planner correctly generated:

```text
RCA Correlation: CPU + Memory + Disk
```

but the portability validator incorrectly interpreted:

```text
$time.earliest$
$time.latest$
```

as external inherited tokens.

They are native properties of the Builder's `time` input and are now normalized to the token root:

```text
time
```

### Result

RCA correlation queries using the Builder time picker now resolve with:

```text
Undefined source tokens: 0
Runtime blockers: 0
```

### Coverage correction

When the user asks for a specific analytic-only output such as RCA, ranking, threshold, trend, or comparison, requirement coverage is now calculated against the explicitly requested analytic outputs.

A request such as:

```text
Show machines with high CPU and determine whether memory or disk is also contributing
```

should therefore report:

```text
1 requested analytic
100% requirement coverage
```

rather than inheriting unrelated generic Machine Health blueprint requirements.


## v1.0.0 Ã¢â‚¬â€ Network Retransmit zero-aware resolver

The Network Retransmits panel previously filtered on:

```text
isnotnull(NetTargetRetransmitCount)
Retransmits > 0
```

That behavior could turn a healthy period with zero observed retransmits into an empty Splunk panel.

v1.0.0 treats zero as a valid observability result.

The portable resolver now:

```text
Retransmits = coalesce(NetTargetRetransmitCount, 0)
```

and keeps network targets in the result set.

The default visualization is now a table so that a valid zero is visible rather than rendering as an empty-looking zero-height bar.

Status values include:

```text
Retransmits detected
No retransmits detected
No retransmit field values observed in selected period
```

The same zero-aware logic is used by dynamic Machine and Network Target analytic recipes, including Top-N, thresholds and RCA workflows.

### Telemetry source

The metric uses:

```text
sourcetype = uberAgent:Process:NetworkTargetPerformance
field      = NetTargetRetransmitCount
```

The corresponding uberAgent data collection setting is `NetworkTargetPerformanceProcess`.


## v1.0.0 Ã¢â‚¬â€ AI Observability Analysis Bundle

This release expands the product from dashboard generation toward observability analysis.

### Anomaly detection

Example:

```text
Detect CPU anomalies for the top 10 machines over the last 7 days.
```

The portable SPL calculates:
- selected-period baseline
- standard deviation
- Z-score
- maximum absolute Z-score
- Normal / Warning / Critical severity

Default thresholds:
- Warning: |Z| >= 2
- Critical: |Z| >= 3

### Baseline / deviation analysis

Example:

```text
Show CPU current vs baseline for machines.
```

Output includes:
- Current
- Baseline average
- P95
- Deviation
- Deviation %
- Z-score
- Severity

The baseline is explicitly the selected dashboard time period; it is not presented as a vendor ML baseline.

### Machine Health Score

Example:

```text
Show machine health score.
```

The score is a transparent prioritization heuristic:

```text
CPU    35%
Memory 35%
Disk   30%
```

The output includes:
- CPU
- Memory
- Disk
- HealthScore
- Severity
- PrimaryPressure
- RecommendedAction

This is a Builder heuristic, not a Citrix or Splunk vendor-defined health score.

### SLO / compliance

Example:

```text
Show ICA RTT compliance under 200 ms by user.
```

The panel calculates the percentage of observed samples meeting the user-defined target and classifies:
- Meeting target >= 95%
- At risk >= 90%
- Below target < 90%

### Telemetry coverage

Example:

```text
Show telemetry coverage for CPU, ICA RTT and network latency.
```

Cross-source telemetry is normalized by Machine and reports:
- sample count per metric
- metrics present
- coverage percentage
- Complete / Partial / Low status

### RCA recommendations

Correlation panels now add:
- BreachCount
- Severity
- LikelyCause
- RecommendedAction

Example:

```text
Find users with high ICA RTT and correlate it with machine CPU and network latency.
```

The RCA remains evidence-based: the generated table shows the underlying metric values alongside the classification.

### Existing capabilities preserved

All previous validated capabilities remain included:
manual metrics, AI dashboard generation, multi-request parsing, Top-N, thresholds,
comparisons, time windows, trends, previous-period comparisons, advanced
aggregation/grouping, multi-condition filters, zero-aware retransmits, portable
RCA and Splunk-ready XML export.


## v1.0.0 Ã¢â‚¬â€ Proactive Impact + Reporting Bundle

This release adds a faster path from telemetry to prioritization and communication.

### Proactive Risk Analysis

Example:

```text
Show the top 10 machines at risk of CPU, memory or disk saturation.
```

The Builder uses current and P95 selected-period pressure to calculate a transparent `RiskScore`, `RiskLevel`, `PrimaryRiskDriver`, and `RecommendedAction`.

Risk is a prioritization heuristic. It is not presented as a predictive ML model or a Citrix/Splunk vendor metric.

### Impact Analysis

Example:

```text
Show the user and application impact of machines with CPU above 80%.
```

The panel:
1. identifies affected machines from the trigger metric;
2. correlates observed session users by machine;
3. correlates observed applications by machine;
4. calculates `Affected Users`, `Affected Applications`, `ImpactScore`, `ImpactSeverity`, and a remediation recommendation.

### Executive Summary

An advanced request can now include:

```text
Include an executive summary.
```

For RCA / risk / impact scenarios the Builder adds an `Executive Observability Summary` panel derived from the evidence panel.

### Technical RCA Details

The prompt may also request:

```text
Include technical RCA details.
```

This adds a separate technical evidence panel for engineering consumption.

### Automatic Dashboard Layout

Natural-language layout intent is now supported:

```text
single column
two columns
three columns
executive layout
compact layout
```

The layout affects both the local Dashboard Canvas and the generated Splunk Classic XML row structure.

### Example combined request

```text
Find users with high ICA RTT and correlate it with machine CPU and network latency.
Include an executive summary and technical RCA details.
Use an executive layout.
```

The Builder can produce:
- Executive Observability Summary
- Technical RCA / correlation evidence
- severity / likely cause / recommendation
- three-column dashboard layout


## v1.0.0 Ã¢â‚¬â€ Smart Dashboards + Drilldowns

This bundle adds six product-level capabilities.

### Automatic KPIs

The Builder can automatically generate single-value KPI panels when the user requests KPIs, a scorecard, or an Executive-oriented dashboard.

Examples include:
- Overall Observability Score
- Critical Scorecard Categories
- Average CPU / Memory / ICA RTT / Latency
- other metric KPIs derived from the same portable metric resolver used by the dashboard

### Observability Scorecard

Example:

```text
Create an observability scorecard with KPIs.
```

The scorecard creates transparent selected-period views for:
- Machine Health
- Session Experience
- Network Health
- Application Resource Health

The score is a Builder prioritization heuristic, not a Citrix or Splunk vendor-defined health score.

### Problem Prioritization

Example:

```text
Prioritize the top 10 problems and tell me what we should fix first.
```

The generated evidence table includes:
- CPU
- Memory
- Disk
- ICA RTT
- observed Users
- observed Applications
- PriorityScore
- Severity
- PrimaryIssue
- RecommendedAction

The prioritization combines technical pressure with observed user/application impact.

### Persona-aware dashboards

Supported persona defaults:
- Help Desk
- Citrix Admin
- EUC Admin
- Application Owner
- Network Admin
- Observability Admin
- Executive

Persona defaults are only used when the prompt does not already contain stronger explicit technical requirements.

### Contextual table drilldowns

Portable table panels can set the matching dashboard filter token after a click:
- Machine -> host
- User -> user
- Application / Website -> application
- Session -> session

The exported Classic XML uses Splunk contextual drilldown tokens and only enables a mapping when the corresponding dashboard filter is available.

### Multi-page planning

Example:

```text
Create a multi-page Citrix administrator troubleshooting dashboard.
```

The Builder assigns panels to logical persona-aware pages.

The new `Export Page XMLs` action exports:
- a page-set manifest JSON
- one Splunk Classic XML file per populated logical page

The normal combined `Export XML` remains available.

### Current delivery roadmap

After v1.0.0, two planned bundles remain for the current project scope:

1. v0.14.x Ã¢â‚¬â€ Release Hardening, complete regression battery, security/public-content audit, UX freeze, packaging validation.
2. v1.0.0 Ã¢â‚¬â€ GitHub Production Release with the complete portable Knowledge Base embedded and no dependency on the maintainer's maintainer source library.


## v1.0.0 Ã¢â‚¬â€ Help Desk Reconnect Compatibility Hotfix

The Help Desk persona exposed a source-version compatibility issue in the reconnect metric.

`CtxAutoClientReconnectCount` was added to the Windows `uberAgent:Session:SessionDetail` sourcetype in uberAgent 7.5.1.

The previous implementation could therefore show empty:
- `Average Reconnects`
- `Session Reconnects`

against older uberAgent deployments.

### New behavior

For uberAgent 7.5.1+:
- reconnect telemetry uses `CtxAutoClientReconnectCount`;
- the maximum cumulative reconnect count is calculated per session;
- zero reconnects remain visible as `No reconnects detected`;
- `Average Reconnects` averages the per-session maximums rather than repeated timer samples.

For older uberAgent releases:
- the panel shows `Reconnect telemetry requires uberAgent 7.5.1+`;
- the KPI shows `Requires uberAgent 7.5.1+`;
- the Builder does not invent a reconnect count from disconnected-state snapshots.

This is a hotfix and does not add another roadmap bundle.


## v1.0.0 Ã¢â‚¬â€ Adaptive Reconnect / Disconnect Fallback

The Help Desk reconnect panels are now useful on both newer and older uberAgent telemetry.

### Direct mode

When `CtxAutoClientReconnectCount` is available:
- Session Reconnect / State Health uses the direct reconnect counter.
- Zero reconnects remain visible.
- The KPI displays `Avg reconnects: <value>`.

### Fallback mode

When `CtxAutoClientReconnectCount` is unavailable:
- the Builder uses the documented `SessionConnectionState` field;
- the detail panel displays the latest state per session;
- disconnected sessions are clearly identified;
- the KPI displays `Disconnected sessions: <count> (state fallback)`.

The fallback is intentionally not called a reconnect count. A disconnected-session snapshot is useful Help Desk evidence, but it is not equivalent to Citrix's direct reconnect counter.

This allows a single public dashboard package to remain useful across older and newer uberAgent environments without inventing telemetry.


## v1.0.0 Ã¢â‚¬â€ Help Desk Metric Integrity Hotfix

The SessionConnectionState fallback introduced in v0.13.2 was useful as session-state evidence but was not semantically equivalent to reconnect telemetry.

A selected-period count such as:

```text
Disconnected sessions: 11
```

must not be used as a replacement for:

```text
Average Reconnects
```

Those values answer different questions.

### Help Desk defaults

The Help Desk persona now defaults to portable troubleshooting metrics that do not depend on the reconnect counter:

```text
ICA RTT
Logon Duration
Network Latency
```

Reconnects is no longer automatically inserted into the Help Desk dashboard.

### Explicit reconnect requests

Reconnects remains available when explicitly requested.

It uses only:

```text
CtxAutoClientReconnectCount
```

When that direct telemetry field is unavailable, the panel reports:

```text
Direct reconnect telemetry unavailable
```

It does not replace the reconnect count with SessionConnectionState or disconnected-session counts.

This change prioritizes metric integrity over forcing every requested concept to display a numeric value.


## v1.0.0 Ã¢â‚¬â€ Customer KPI Threshold Profiles

Customers can define KPI policies directly in the Builder. Each metric can have a custom title, Warning threshold, Critical threshold, Higher-is-worse or Lower-is-worse direction, and Average / Maximum / P95 aggregation.

Custom Critical thresholds take priority over generic Builder defaults in RCA, proactive risk and impact trigger logic.

Profiles are stored locally in browser localStorage and can also be exported/imported as portable JSON. The profile contains configuration only; it contains no customer telemetry or credentials.


## v1.0.0 Ã¢â‚¬â€ Release Candidate / Hardening

v1.0.0 freezes the current product feature set and prepares the project for v1.0 production publication.

This phase adds release engineering rather than another large analytics feature set:

- consolidated regression validation
- resolver portability validation
- corrected Splunk time-token root handling
- current public metric taxonomy audit
- customer threshold-profile schema and sample
- public-runtime security scanning
- production-only launcher with no maintainer source library dependency
- production release-tree builder that excludes maintainer/test tooling
- full Knowledge Base staging helper for the final v1.0 release
- release-candidate checklist and reports

### Production separation

The development repository may still contain migration/build/audit utilities for the maintainer.

The generated public release tree deliberately excludes:
- migration scripts
- maintainer source library preparation tools
- test harnesses
- internal build tooling

The production launcher expects the portable Knowledge Base to already be embedded. It does not reference `[maintainer-source-library]`, OpenAI, an API key, Python, Node, a database, or a web server.

### Final Knowledge Base gate

The ChatGPT development package can carry a bootstrap Knowledge Base because the maintainer workstation already owns the validated complete portable catalog.

Before v1.0, run:

```powershell
.\Stage-FullKnowledgeBase-For-v1.ps1
```

The script finds the largest complete portable catalog under the local Builder workspace, embeds it in the current release candidate, regenerates the browser catalog, and requires release validation to pass.

Then:

```powershell
.\Build-ReleaseCandidate.ps1
```

The build refuses to produce the production tree unless the full portable Knowledge Base is present.
