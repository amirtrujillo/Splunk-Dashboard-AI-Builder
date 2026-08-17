# Architecture â€” GitHub Portable Edition

## Design goal

A user who knows Splunk should be able to download the GitHub repository and immediately create a custom dashboard without access to the maintainer's internal source library.

```text
GitHub Repository
|
+-- app/
|   +-- index.html
|   +-- splunk_query_catalog.js
|
+-- knowledge-base/
|   +-- splunk_query_catalog.json
|
+-- examples/
+-- docs/
+-- reports/
+-- Start-SplunkDashboardAIBuilder.cmd
+-- Start-SplunkDashboardAIBuilder.ps1
|
v
Local Browser Application
|
+-- Intent interpreter
+-- Persona detector
+-- Purpose/template selector
+-- Observability relationship graph
+-- Semantic/lexical retrieval
+-- Query diversification
+-- Requirement coverage
+-- Confidence scoring
+-- Controlled SPL token adaptation
+-- XML composer
|
v
Import-ready Splunk Simple XML
```

## Intelligent planner

The planner is deterministic and local.

It interprets:
- requested platform/domain;
- metrics;
- entities;
- symptoms;
- use case;
- persona;
- purpose.

It then uses an observability relationship graph to broaden troubleshooting requests appropriately.

Example:

```text
Citrix
  -> User Sessions
  -> Machines / VDA
  -> Applications
  -> Network
```

This means a request such as "troubleshoot slow Citrix sessions" does not produce only Citrix-labelled panels. It can intentionally combine session, VDA, application and network evidence.

## Knowledge Base portability

The internal extraction process may reference private local source paths. Those paths are development metadata and are not required by end users.

The public Knowledge Base keeps:
- query ID
- domain/context
- dashboard title
- source file name
- metrics
- entities
- use cases
- dependencies
- visualization guidance
- quality score
- SPL

It removes:
- absolute local source paths

## Runtime dependencies

None beyond a modern browser. The Windows launcher is convenience only.

## Future optional integrations

External LLMs may be offered later as optional plugins, but the GitHub edition must remain completely functional without them.
