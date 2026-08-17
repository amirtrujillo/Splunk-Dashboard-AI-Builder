# Release Candidate Checklist — v0.14.0

## Product behavior frozen

No major new user-facing features are planned after this release candidate.
Only defects, compatibility corrections, security fixes, documentation fixes,
and final Knowledge Base packaging should be accepted before v1.0.0.

## Required v1.0 gates

- [ ] Full portable Knowledge Base embedded in the repository (production catalog; not bootstrap sample).
- [x] Manual Domain + Metrics workflow preserved.
- [x] AI Dashboard Assistant workflow preserved.
- [x] Natural-language multi-request analytics.
- [x] Top/Bottom N, thresholds, comparisons, trends, previous period.
- [x] P95/P99/Avg/Max/Min/Sum/Count and group-by.
- [x] RCA/correlation and recommendations.
- [x] Anomaly/baseline/health/SLO/telemetry coverage.
- [x] Proactive risk and impact analysis.
- [x] Automatic KPIs, scorecards, prioritization.
- [x] Persona-aware planning.
- [x] Contextual drilldowns.
- [x] Multi-page planning/export.
- [x] Customer-configurable KPI thresholds.
- [x] Zero-aware network retransmits.
- [x] Reconnect metric integrity preserved.
- [x] Splunk-ready XML sanitization.
- [x] No OpenAI API dependency.
- [x] No database/server dependency.
- [x] Production launcher contains no maintainer source-library dependency.
- [x] Resolver templates reject KQL/runtime token blockers.
- [ ] Final full-KB public-content/security scan after staging the production catalog.
- [ ] Final GitHub release tree generated from full-KB source.
- [ ] Final real Splunk smoke test of v1.0 package.

## Final two commands on maintainer workstation

```powershell
.\Stage-FullKnowledgeBase-For-v1.ps1
.\Build-ReleaseCandidate.ps1
```

The first stages the largest complete portable catalog already present under
`C:\Splunk-Dashboard-AI-Builder`. The second refuses to build a production tree
unless the full portable Knowledge Base is embedded.
