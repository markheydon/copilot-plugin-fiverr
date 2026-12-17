# Uploading to Microsoft 365 admin center

After you build the zip with [packaging.md](packaging.md), an **admin** installs it for the organization.

1. Sign in to the [Microsoft 365 admin center](https://admin.microsoft.com).
2. Go to **Agents** → **Tools** → **Registry**.
3. Select **Upload** and choose `dist/fiverr-mcp-copilot.zip`.
4. Review components (the Fiverr MCP connector), then continue.
5. **Scope users** - all users or specific users/groups.
6. Review and **Install**.

Official guidance: [Manage plugins, skills, and MCP servers](https://learn.microsoft.com/en-us/microsoft-agent-365/admin/manage-plugins-skills-mcp-servers).

This connector package is **unofficial** (not from Fiverr). Retire it if an official Fiverr Copilot plugin is published later.