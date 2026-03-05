# Connectors

This plugin uses placeholder connector names (prefixed with `~~`) in skill files. Replace them with the actual MCP server endpoints for your institution's tool stack.

## Connector Map

| Placeholder | What it does | Common options |
|---|---|---|
| `~~google-workspace~~` | Drive, Docs, Gmail, Calendar | Google Workspace MCP (official) |
| `~~microsoft-365~~` | SharePoint, Outlook, Teams | Microsoft 365 MCP (official) |
| `~~grants-portal~~` | Grants.gov, NIH Reporter, sponsor FOA search | Grants.gov MCP, NIH API |
| `~~lms~~` | Course content, assignments, grade data | Canvas MCP, Blackboard REST API |
| `~~academic-db~~` | Literature search | PubMed MCP, Sefaria-style custom MCP for JSTOR/Scopus |

## Setup

1. Open `.mcp.json` in this plugin directory
2. Replace each `~~placeholder~~` URL with your institution's actual MCP server endpoint
3. If your institution uses one workspace platform (Google or Microsoft, not both), remove the unused server to reduce context overhead
4. If you don't have LMS MCP access, remove that server — the plugin works without it; LMS-dependent steps will be skipped

## Institution-Specific Notes

**Google Workspace institutions:** The google-workspace connector handles Drive, Docs, Gmail, and Calendar. One server covers all four.

**Microsoft 365 institutions:** The microsoft-365 connector covers SharePoint (file storage), Outlook (email drafting), and Teams (scheduling). One server covers all three.

**Research-intensive institutions:** Prioritize the grants-portal and academic-databases connectors. These are most heavily used in grant-writing and scholarly-writing workflows.

**Teaching-focused institutions:** Prioritize the LMS connector. Course design and grading workflows benefit most from it.
