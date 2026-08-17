# Portable Splunk Knowledge Base

This directory contains the JSON version of the Knowledge Base bundled with the public repository.

The runtime browser application uses:

```text
app/splunk_query_catalog.js
```

The canonical portable source is:

```text
knowledge-base/splunk_query_catalog.json
```

Repository maintainers regenerate both files with:

```powershell
.\Prepare-PortableKnowledgeBase.ps1
```

The public Knowledge Base intentionally excludes absolute source paths from the maintainer's development machine.
