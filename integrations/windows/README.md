# Windows autostart

The `BenchStudioApi` Scheduled Task starts the Bench Studio API server when the
current user logs on. It runs in the repository root and does not require
administrator access.

The API must be running for the MCP server and any agent integration to work.
The default API port is `8787`, matching `server/server.mjs`.

## Register

```powershell
powershell -ExecutionPolicy Bypass -File integrations/windows/register-bench-autostart.ps1
```

To use another port:

```powershell
powershell -ExecutionPolicy Bypass -File integrations/windows/register-bench-autostart.ps1 -Port 5000
```

## Manage

```powershell
schtasks /query /tn BenchStudioApi
Start-ScheduledTask -TaskName BenchStudioApi
Stop-ScheduledTask -TaskName BenchStudioApi
```

Registration does not start the task immediately; use the start command above
or sign out and back in.

## Remove

```powershell
powershell -ExecutionPolicy Bypass -File integrations/windows/unregister-bench-autostart.ps1
```
