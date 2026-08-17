# Security and Publication Policy

## Public repository requirement

The GitHub repository must not contain:
- private local filesystem paths
- personal email addresses
- private IP addresses embedded in environment-specific SPL
- internal UNC paths
- API keys or credentials
- secrets
- private hostnames intentionally tied to the maintainer's environment

## Knowledge Base sanitization

`Prepare-PortableKnowledgeBase.ps1`:
- removes full local source paths from metadata;
- preserves reusable source file names and dashboard references;
- preserves SPL exactly to avoid silently changing query behavior;
- scans SPL for potentially private literals;
- writes `reports\PortableKB_SecurityScan.csv`.

Potentially sensitive SPL is not silently rewritten. It must be reviewed before GitHub publication.

## No external AI dependency

The public v1.0.0 portable edition has no OpenAI API dependency and sends no dashboard request to an external AI service.

## Exported dashboards

Users remain responsible for reviewing dashboards before production deployment, especially:
- indexes
- sourcetypes
- macros
- data models
- lookups
- saved searches
- tokens
- environment-specific field names
