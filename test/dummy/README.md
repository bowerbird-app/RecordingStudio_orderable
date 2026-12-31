# Dummy App

This Rails app exists to validate Recording Studio Orderable inside a realistic host application.

## What It Covers

- Devise authentication with a seeded admin user
- `Current.actor` wiring for Recording Studio and addon events
- Accessible grants on Workspace; home loads that workspace through Accessible
- Workspace, project, folder, and page examples
- Explicit orderable opt-in on `Folder` only, limited to `Page` children
- Sibling reorder on the home page through Flatpack buttons and a drag-and-drop modal. FlatPack 0.5 moves `#reorder-pages-modal` to `document.body`, so refresh listens on `window` and only for that modal.
- Events page for `log_event!` reorder history
- Recording Studio core default layout, not a sidebar shell
- Recording Studio API at `/recording_studio_api` for `reorder` and `move_position`

## Quick Start

```bash
bundle install
bin/rails db:setup
bin/dev
```

Then sign in with:

- Email: `admin@admin.com`
- Password: `Password`

## Useful Routes

- `/` - dummy app demo home page
- `/events` - reorder event history
- `/recording_studio` - mounted Recording Studio engine
- `/recording_studio_orderable` - addon overview page
- `/recording_studio_api/api/v1/folders/:id/actions/reorder` - JSON sibling reorder
- `/recording_studio_api/api/v1/folders/:id/actions/move_position` - JSON sibling index move
