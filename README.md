# Apteva Tasks app

Mission board for an Apteva instance — agents create and complete tasks
via MCP tools; the dashboard tracks them live. Reference implementation
of an Apteva App (uses [`app-sdk`](https://github.com/apteva/app-sdk)).

## Surfaces

- **MCP tools**: `tasks_create`, `tasks_list`, `tasks_update`, `tasks_complete`
- **HTTP routes**: `GET/POST /instances/:id`, `PUT/DELETE /tasks/:id` (proxied through apteva-server at `/apps/tasks/...`)
- **UI panel**: `Tasks` tab on each instance's detail page (loaded from `/ui/AppPanel.umd.js`)
- **Database**: per-install SQLite at `/data/tasks.db`

## Local development

```bash
APTEVA_GATEWAY_URL=http://localhost:5280 \
APTEVA_APP_TOKEN=dev-token \
APTEVA_INSTALL_ID=0 \
APTEVA_PROJECT_ID=local \
go run .
```

The sidecar listens on `:8080`. Test it directly:

```bash
curl -H "Authorization: Bearer dev-token" \
     -X POST http://localhost:8080/instances/1 \
     -d '{"title":"first task"}'
```

## Deploying

The orchestrator deploys this app's image (`ghcr.io/apteva/app-tasks:<version>`)
when an apteva-server install runs through the install flow. CI in
`.github/workflows/release.yml` builds and pushes on every tag.

## License

MIT
