# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [0.13.0] - 2026-12-31

### Changed

- Development and dummy Gemfiles pin Recording Studio `v7.17.0` (`~> 7.17`), Accessible `v0.71.0`, Metrics `v0.12.0`, Trashable `v1.3.4`, Admin `v2.34.1`, API `v1.33.0`, Icons `v0.6.0`, Logs `v0.9.0`, Moveable `v6.1.1`, and Flatpack `v0.5.42` (`~> 0.5`).
- The dummy Gemfile also pins Attachable `v0.49.2`, Cache `v0.11.0`, Site Settings `v0.7.1`, OAuth `v0.30.0`, and MCP `v0.58.0` (`~> 0.58`). The previous MCP range `>= 0.45`, `< 0.46` is gone.
- The dummy API initializer sets `root_type` to `Workspace` and drops `api_management_authorization_required`. Dummy schema includes the OAuth tables that OAuth `0.30` migrates. The dummy reorder refresh listens on `window` because Flatpack `0.5` moves the modal to `document.body`.
- Runtime gemspec floors stay Recording Studio `>= 7.0`, `< 8.0`, Accessible `>= 0.44.0`, `< 1.0`, Flatpack `>= 0.1.315`, and Rails `~> 8.1.0`. Product behavior is unchanged.
- Security: lockfile-only dependency updates (action_text-trix 2.1.21, addressable 2.10.0, bootsnap 1.27.1, crass 1.0.10, nokogiri 1.20.0, puma 8.2.1, rack 3.2.9, rdoc 8.2.0, rubyzip 3.10.2, simplecov 1.3.3, websocket-driver 0.9.2, websocket-extensions 0.3.0). Dummy `simplecov` pin loosened from `~> 0.22` to `~> 1.3` so 1.3.3 can install.
- CI retries the dummy `bundle install` up to three times when a git checkout of a Recording Studio gem fails.

### Upgrade notes

- Bump to `0.13.0`. No Orderable migration. Host floors in the gemspec are unchanged.
- This repository's development and dummy pins moved. Hosts keep the existing gemspec floors.
- FlatPack 0.5 moves `#reorder-pages-modal` to `document.body`. A host listening for `flat-pack--table-sortable:saved` on a parent element misses the event and must listen on `window` instead.

## [0.12.4] - 2026-11-30

### Fixed

- Orderable MCP tools are named from the orderable parent. `order_<parent>` runs `reorder` and `move_<parent>` runs `move_position`. The noun is that parent's token from `RecordingStudioMcp.tool_name`. A parent that allows one child type keeps the parent name, so registration does not take a tool name that already belongs to the child.
- Dummy system tests keep going when Chrome rejects Capybara's session reset. Capybara 3.40 calls `Storage.clearDataForOrigin` with origin `*`. Chrome 158 answers that `*` is not a valid URL. The reset then clears cookies with `Network.clearBrowserCookies`.

### Upgrade notes

- Bump to `0.12.4`. No Orderable migration.
- Hosts that load Recording Studio MCP and listed a child name (`order_list_item`, `move_list_item`) switch to the parent name (`order_list`, `move_list`). `Folder` that allows only `Page` is `order_folder` and `move_folder`.
- Action names, fields, routes, authorization, position writes, and the `reordered` event are unchanged. `override_openapi` still does not rename the tools.

## [0.12.3] - 2026-11-24

### Fixed

- Creating several children at the same time under one orderable parent no longer deadlocks. Orderable does not assign a position when a child is created. New children keep a `NULL` `recording_studio_orderable_position` and list after positioned siblings, by `created_at` then `id`, until reorder, move, or append writes a contiguous position for every eligible sibling.

### Upgrade notes

- Bump to `0.12.3`. No Orderable migration.
- Consumers that read `recording_studio_orderable_position` directly must handle `NULL`. A new child stays `NULL` until reorder, move, or append. A parent change or a restore from trash can still write that one child. The `reordered` event shape is unchanged.

## [0.12.2] - 2026-11-23

### Added

- Named Recording Studio MCP tools for each recordable type that includes Orderable. One allowed child type names the tools from that child's public name (`order_list_item` and `move_list_item`). Several allowed types, or no `allows:`, use the parent's public name. A type without Orderable gets no tool. Registration does nothing when Recording Studio MCP is not loaded. The gemspec does not depend on `recording_studio_mcp`.

### Changed

- API summaries, descriptions, field descriptions, and success text for `reorder` and `move_position` are written for HTTP clients. MCP tool text stays in `RecordingStudioOrderable::McpCopy`.
- MCP tool nouns come from `RecordingStudioMcp.tool_name`. `tool_names` is empty until that gem is loaded.

### Upgrade notes

- Bump to `0.12.2`. No Orderable migration.
- OpenAPI text for `reorder` and `move_position` changed. Action names, fields, routes, authorization, position writes, and the `reordered` event did not.
- Hosts that load Recording Studio MCP need `>= 0.45` and `< 0.46`. Include `RecordingStudioOrderable::McpCopy.tool_names` on the MCP server. `order_<noun>` runs `reorder`. `move_<noun>` runs `move_position`.
- `RecordingStudio::Orderable::Api.override_openapi` still sets the OpenAPI title and description for one type and one action. It does not rename the named tools.
- Action names, fields, routes, authorization, position writes, and the `reordered` event are unchanged.

## [0.12.1] - 2026-11-23

### Fixed

- Creating a child on an orderable parent now assigns the end sibling position, the same as a parent change. A non-orderable parent or a type the parent does not `allows` still keeps a blank or default position.
- Dummy Puma is `8.1.2` so `bin/bundler-audit` is clean of GHSA-4v6q-hvv7-49h9 and GHSA-rhww-p99c-hgj9.
- Dummy Brakeman is `8.1.1`. `.ruby-version` is `3.3.14` so `bin/brakeman --ensure-latest` is clean of CVE-2026-132825.

### Upgrade notes

- Bump to `0.12.1`. No Orderable migration. Existing children keep their stored positions. New children of an orderable parent land at the end of that parent's list.
- Dummy and development `.ruby-version` is `3.3.14`. Gemspec still requires `>= 3.3.0`.

## [0.12.0] - 2026-11-19

### Changed

- Development and dummy Gemfiles pin Recording Studio `v7.8.0` (`~> 7.8`), Accessible `v0.56.0`, Trashable `v1.2.3`, Metrics `v0.10.0`, Admin `v2.19.1`, API `v1.19.0`, Icons `v0.5.0`, Logs `v0.8.2`, Moveable `v6.0.3`, and Flatpack `v0.2.0` (`~> 0.2`).
- The dummy app drops the manual `flat_pack/heroicons` importmap pin. Reorder modal coverage asserts the server-rendered bars icon SVG.

### Upgrade notes

- Bump to `0.12.0`. No Orderable migration. Gemspec floors stay Recording Studio `>= 7.0`, `< 8.0`, Accessible `>= 0.44.0`, `< 1.0`, and Flatpack `>= 0.1.315`.
- Hosts MUST run the Recording Studio `7.4`, `7.5`, and `7.7` migrations if they have not: `add_recording_studio_recordings_root_type_creation_index`, `enforce_recording_studio_recording_root_invariant`, and `replace_recording_studio_recordings_root_index`. This dummy does not copy those migrations.
- flat_pack 0.2.0 is supported; hosts moving to 0.2 must remove the manual `flat_pack/heroicons` importmap pin and any `flat-pack--icon` controller registration.

## [0.11.1] - 2026-11-18

### Changed

- Development and dummy Gemfiles pin Recording Studio `v7.7.1`, Accessible `v0.54.1`, Trashable `v1.2.1`, Metrics `v0.9.2`, Admin `v2.19.0`, API `v1.16.0`, Icons `v0.4.2`, Logs `v0.8.1`, Moveable `v6.0.2`, and Flatpack `v0.1.378`.
- The dummy app adds `config/recording_studio_api.yml` with `shared: {}` so API `1.12` and newer can boot.
- The dummy app copies API migration `20261117000024_add_owner_to_recording_studio_api_api_clients` so `ProvisionApiClient` can store `owner`.

### Upgrade notes

- Bump to `0.11.1`. No Orderable migration. Gemspec floors stay Recording Studio `>= 7.0`, `< 8.0` and Accessible `>= 0.44.0`, `< 1.0`.
- Hosts MUST run the Recording Studio `7.4`, `7.5`, and `7.7` migrations: `add_recording_studio_recordings_root_type_creation_index`, `enforce_recording_studio_recording_root_invariant`, and `replace_recording_studio_recordings_root_index`. This dummy does not copy those migrations.
- Hosts on Recording Studio API `1.4` or newer run `20261117000024_add_owner_to_recording_studio_api_api_clients` and set `owner` on each existing API client. A key with no owner sees nothing.
- Hosts that mount API `1.12` or newer need `config/recording_studio_api.yml`. A file with `shared: {}` is enough to boot.

## [0.11.0] - 2026-11-18

### Added

- `RecordingStudio::Orderable::Api.override_openapi(type:, action:, title:, description:)` sets the OpenAPI title and description for `reorder` or `move_position` on one recordable type. `openapi_for(action:, type: nil)` returns that copy. Another type, the other action, or an unknown type keeps the generic summary and description.

### Upgrade notes

- Bump to `0.11.0`. No migration.
- Call `override_openapi` when a type's MCP title should differ from the generic "Type - Reorder" or "Type - Move Position" label. Action names, fields, routes, authorization, position writes, and the `reordered` event are unchanged.

## [0.10.1] - 2026-11-17

### Changed

- Public MCP copy for `reorder` and `move_position`. Summaries, action text, and input field descriptions follow the same style as other gem-owned capability actions. Action names, fields, and behavior did not change.

### Upgrade notes

- Bump to `0.10.1`. No migration. MCP and OpenAPI text for this gem's `reorder` and `move_position` actions changed. Action names and fields did not.

## [0.10.0] - 2026-11-15

### Changed

- Gemspec requires `recording_studio` `>= 7.0`, `< 8.0` and `recording_studio_accessible` `>= 0.44.0`, `< 1.0`.
- Development and dummy Gemfiles pin Recording Studio `v7.0.0`, Accessible `v0.44.0`, Trashable `v0.17.0`, Admin `v2.16.0`, and API `v0.23.4`. Metrics stays `v0.8.0`. Icons, Logs, Moveable, and Flatpack stay on `v0.2.1`, `v0.7.4`, `v4.1.1`, and `v0.1.356`.
- Seeds and tests that create a root call `RecordingStudio.create_root_recording!`. Lookups stay on `root_recording_for`.
- The dummy `authorize_write` callback stays `actor.present?`. It does not set `allow_unauthorized_writes`.
- The dummy no longer registers the `:trashable` recording filter. Trashable `0.17.0` registers it. The installed core migration that adds `root_recording_id` to events stays in the dummy app.
- Dummy lockfile updates `msgpack` to `1.8.7` and `puma` to `8.1.0`.

### Upgrade Notes

- Bump to `0.10.0`. No Orderable migration.
- Require Recording Studio `7.0` or newer and below `8.0`, and Accessible `0.44.0` or newer and below `1.0`.
- Paths that created a root with `root_recording_for` call `create_root_recording!(recordable, actor:)`. Lookups keep `root_recording_for` and handle `nil`.
- Set `config.authorize_write`. Leave `allow_unauthorized_writes` unset.
- Sibling order still reads `Recording.kept`. Install Trashable `0.17.0` or newer so trashed children stay out of order. Hosts do not register that filter themselves.
- Dummy apps that copy this lockfile should `bundle update msgpack puma`. Hosts on current Puma 8 and msgpack should do the same.

## [0.9.0] - 2026-11-14

### Changed

- Sibling position writes follow the rows that move. `move!` shifts the indexes between the old and new position in one `update_all` (`position = position ± 1` on the parent's kept children), then writes the moved row with `update_columns`. `reorder!` writes the changed rows in one `UPDATE ... CASE`. `append!` writes the appended row when the other siblings already have their final positions. Moving a child to the end of a dense list shifts that open tail in one update, then writes the appended row.
- Those writes skip callbacks and do not change `updated_at`. Positions stay a dense `0..n-1` sequence. Gaps, duplicates, and nils are normalized by rewriting the rows that differ.
- `idx_rs_recordings_orderable_sibling_position` on `(parent_recording_id, recording_studio_orderable_position)` is unchanged.

### Upgrade Notes

- Bump to `0.9.0`. No Orderable migration.
- Do not rely on recording callbacks or `updated_at` when a sibling list is reordered.
- The next reorder, move, or append turns gaps, duplicate positions, or nils into `0..n-1`.

## [0.8.0] - 2026-11-14

### Changed

- Sibling lists, reorder, move, and append read children through `Recording.kept`. Core applies the registered recording filters. Orderable no longer checks for a `trashed_at` column and no longer calls `recording_studio_trashable_active`.
- Gemspec requires `recording_studio` `>= 6.14.0`. Development Gemfiles pin tag `v6.14.0`. Trashable stays at tag `v0.14.0` because `v0.16.0` is not tagged. Accessible, Admin, and API still need that gem, so the development dependency stays.

### Upgrade Notes

- Bump to `0.8.0`. No Orderable migration. Require Recording Studio `6.14.0` or newer. Copy core migration `20261114090000_add_root_recording_id_to_recording_studio_events` if the host does not have it yet.
- Trashed children stay out of order when an addon has registered a recording filter. Trashable `0.16.0` registers `:trashable`. Until that tag exists, a host on Trashable `0.14.0` needs that registration itself or trashed rows stay in `Recording.kept`.
- `recording_studio_orderable_children` still returns a relation and still preloads `recordable`. Reorder, move, and append still read eligible children inside the parent lock.

## [0.7.1] - 2026-11-14

### Changed

- `recording_studio_orderable_children` (`SiblingOrder#children`) preloads each child's `recordable`. A view that reads `recording.recordable` loads one query per recordable type. The return value stays an ActiveRecord relation, so hosts can still chain scopes and column aggregates such as `maximum`.
- Development Gemfiles pin Recording Studio `v6.7.0`, Accessible `v0.32.0`, Metrics `v0.8.0`, Trashable `v0.14.0`, Admin `v2.13.0`, API `v0.23.0`, and Flatpack `v0.1.356`. Icons, Logs, and Moveable stay on `v0.2.1`, `v0.7.4`, and `v4.1.1`. Host floors in the gemspec are unchanged.

### Upgrade Notes

- Bump to `0.7.1`. No Orderable migration and no host API change.
- `recording_studio_orderable_children` still returns a relation. `where`, `exists?`, `find_by`, and `maximum` keep working. Recordables load in separate queries, one per type.
- Reorder, move, and append still read eligible children inside the parent lock. They do not reuse a previously loaded `child_recordings` association, and they do not preload recordables.

## [0.7.0] - 2026-11-13

### Breaking

- `SiblingOrder#reorder!` rejects the whole call before writing positions when `ordered_recording_ids` includes a missing, foreign, already-trashed, or duplicate id. It raises `RecordingStudioOrderable::InvalidChild` with that message. Positions stay unchanged. A partial list of unique eligible ids still moves listed children to the front and appends the rest by `created_at` then id. An empty list is unchanged.

### Upgrade Notes

- Bump to `0.7.0`. No Orderable migration.
- Stop sending stale, foreign, trashed, or repeated ids in `ordered_recording_ids`. Hosts that mapped `InvalidChild` to HTTP 422 already get that status from `reorder` as well as `move_position`.
- Callers that relied on bulk reorder ignoring bad ids must send only unique eligible children. Omitting eligible children is still allowed.

## [0.6.0] - 2026-11-12

### Added

- `reorder` and `move_position` Recording Studio API capability actions. They wrap `recording_studio_orderable_reorder!` and `recording_studio_orderable_move!`. MCP uses the generic `capability_action` path. The action is not named `:move`.
- Dummy mounts Recording Studio API `v0.21.3` and covers 200, 403, 404, and 422.

### Upgrade Notes

- Bump to `0.6.0`. No Orderable migration.
- There is no runtime gemspec dependency on Recording Studio API. Hosts that already mount API get the actions when this gem loads. List `reorder` and `move_position` on orderable types in `capability_actions`. Do not put `recording_studio_orderable_position` on create or update.
- Access matches the screens: `required_role` plus `access_grant.authorize!` with `authorization_role` (default `:edit`) on the parent recording.

## [0.5.0] - 2026-11-06

### Breaking

- Reorder, move, and append always call `RecordingStudioAccessible.authorized?` with `authorization_role` (default `:edit`). The check lives on `SiblingOrder` so a direct `reorder!` / `move!` / `append!` cannot skip it. A missing Accessible check, a blank grant, or a false result denies. The previous fail-open path is gone.
- `authorization_resolver`, `use_recording_studio_accessible`, and `accessible_module` are removed.
- Runtime dependency `recording_studio_accessible` `>= 0.24.2`. Development pins Recording Studio tag `v6.5.0`, Accessible tag `v0.24.2`, Trashable tag `v0.12.3`, and Metrics tag `v0.7.3`.
- The dummy app enables `:accessible` on Workspace, grants the seeded admin owner access, and loads home through Accessible instead of `Workspace.first`.

### Upgrade Notes

- Bump to `0.5.0`. No Orderable migration.
- Install Accessible 0.24.2 or newer. Enable `:accessible` on roots and grant `:edit` (or stronger) to actors who may reorder.
- Delete Orderable `authorization_resolver` and `use_recording_studio_accessible` settings. A host that authorized reorder itself must grant Accessible roles instead.
- Callers that reached reorder when Accessible was unloaded, turned off, or replaced by a resolver will now be denied until Accessible allows them.

## [0.4.9] - 2026-11-05

### Changed

- Lockfiles use Rails 8.1.4.1, rack 3.2.8, nokogiri 1.19.7, loofah 2.25.3, and rails-html-sanitizer 1.7.2.

### Upgrade Notes

- Bump to `0.4.9`. No migration and no host API change. Hosts should `bundle update rails rack nokogiri loofah rails-html-sanitizer`.

## [0.4.8] - 2026-10-30

### Removed

- `docs/gem_template` is gone. Copilot instructions point at the top-level README.
- The Rails architect agent no longer uses gem-template paths, and `bin/rename_gem` is gone.

### Upgrade Notes

- Bump to `0.4.8`. No migration and no host API change.

## [0.4.7] - 2026-10-30

### Changed

- Sibling lists skip recordings with `trashed_at` set when that column exists. If the recording model defines `recording_studio_trashable_active`, that scope is used instead. Orderable does not depend on RecordingStudio_trashable.
- When a recording's parent changes, Orderable assigns the end position, or clears it, in `before_update`. The parent change stays in `saved_changes`, and the recording row is written once. Orderable does not change the parent.
- Restoring a trashed child on an orderable parent keeps a free position. A blank or colliding position moves to one past `maximum(:recording_studio_orderable_position)`.
- Placing a child locks the parent before the child write, the same order as `reorder!`.

### Upgrade Notes

- Bump to `0.4.7`. No migration.
- A host that stores `trashed_at` on `recording_studio_recordings` will no longer see trashed children in order. Hosts without that column are unchanged.
- Moving a recording to a new parent now changes its sibling position in that same save. A position passed in the same save is replaced. Restoring a trashed child can move it to the end when its old position is blank or already taken.

## [0.4.6] - 2026-10-30

### Changed

- The engine overview and the dummy screens use FlatPack Stack, Cluster, Card, Button, Text, and CodeBlock. The dummy no longer ships a hand-rolled icon sprite.
- The reorder modal saves through FlatPack's table `reorder_url`. Row ids stay strings, including UUIDs. The page-reorder Stimulus shim is gone. After that save, the dummy home reloads so the list behind the modal shows the new order.
- The dummy events "when" column uses FlatPack Timestamp. Its tooltip shows the full time. Metadata is a CodeBlock in the leftover table column. The code scrolls inside the block, and the block stays inside the table.
- The overview code sample is `include RecordingStudio::Capabilities::Orderable.to HOST`. The line above it is "Add this to the parent type whose children should be sortable." The dummy host locale shows that line as "[host override] Add this to the parent type whose children should be sortable." so a boot-order override is visible on the overview.
- Development lockfiles use rack 3.2.8. Rack 3.2.7 is covered by the November 2026 advisories.

### Upgrade Notes

- Bump to `0.4.6`. No migration. The locale keys are unchanged.
- `recording_studio.orderable.home.body_before` is now "Enable ordering". `body_after` is now "Add this to the parent type whose children should be sortable." A host override of those keys still wins, and it keeps the previous English until the host updates the override.
- Hosts that copied `page_reorder_controller.js` can delete it and set `reorder_url:` on `FlatPack::Table`. The PATCH body is FlatPack's `reorder.items` list. Each `id` is the row id string.

## [0.4.5] - 2026-10-30

### Changed

- Development Gemfiles pin `recording_studio` tag `v6.3.0` and `flat_pack` tag `v0.1.332`.
- Host floors stay `recording_studio` >= 6.1.0 and `flat_pack` >= 0.1.315. `view_component` stays 4.19.0, inside >= 4.14 and < 5.

### Upgrade Notes

- Bump to `0.4.5`. No migration and no host API change.
- A host may stay on Recording Studio 6.1.0 and Flatpack 0.1.315. This repository's Gemfiles and the dummy app install the newer tags.

## [0.4.4] - 2026-10-30

### Changed

- Configuration loading wraps `Psych::Exception`, `TypeError`, and `ArgumentError` as `ConfigurationLoadError`. That includes YAML syntax errors and disallowed classes. An invalid `layout` is still wrapped, because `layout=` raises `ArgumentError`. Other errors propagate.
- The README states that `recording_studio_orderable_move!` is a sibling index. Do not call Moveable to reorder siblings. Do not use Orderable move! to change parent.

### Upgrade Notes

- Bump to `0.4.4`. No migration and no rename of `recording_studio_orderable_move!`.
- A configuration failure that is not `Psych::Exception`, `TypeError`, or `ArgumentError` is no longer wrapped.

## [0.4.3] - 2026-10-30

### Changed

- Authorization calls `RecordingStudioAccessible.authorized?(actor:, recording:, role:)` when a resolver is unset and Accessible is in use. Accessible errors propagate. Blank actors are passed through.
- With no resolver and Accessible not in use, reorder still allows every caller. The README states that warning.
- A denial raises `RecordingStudioOrderable::NotAuthorized`. The engine controller responds with HTTP 403.
- `capability_options_for` no longer rescues `NoMethodError`.
- `config.accessible_module` optionally replaces the `RecordingStudioAccessible` constant. `RecordingStudioOrderable.reset_configuration!` and `configuration=` replace test code that wrote the configuration instance variable.
- Development dependency `minitest-mock` provides `Object#stub`. It is not a runtime dependency.

### Upgrade Notes

- Bump to `0.4.3`. No migration.
- Rescue `RecordingStudioOrderable::NotAuthorized` instead of `ArgumentError` when a reorder is denied. Host controllers that call `reorder!`, `move!`, or `append!` should respond with HTTP 403.
- Do not rely on Accessible errors becoming `false`, or on a blank actor being denied before Accessible runs.
- Set `authorization_resolver`, or load Accessible with `use_recording_studio_accessible` left true, before a request can reorder. Otherwise every caller is allowed.

## [0.4.2] - 2026-10-30

### Changed

- CI creates and uses the `recording_studio_orderable_test` database.
- CI runs Bundler Audit and Brakeman on the dummy app. RuboCop, gem tests, and dummy tests stay in the test job.
- Dummy development dependency `brakeman` is `8.1.0`, which is what `bin/brakeman` requires.

### Upgrade Notes

- Bump to `0.4.2`. No migration and no host API change.

## [0.4.1] - 2026-10-30

### Changed

- Dummy database defaults are `recording_studio_orderable_development` and `recording_studio_orderable_test`. The devcontainer uses the same development name.
- Dummy Gemfile drops unused scaffold gems: `jbuilder`, `image_processing`, `solid_cache`, `solid_queue`, `solid_cable`, `kamal`, and `thruster`.
- RuboCop no longer excludes template paths `lib/gem_template/**` or `test/services/**`.

### Removed

- Dummy Stimulus `hello_controller`, PWA views, the empty makeup-artist examples directory, and `bin/thrust`.

### Notes

These git tags do not match a product release. They stay as they are. This changelog does not retag them.

- `0.2.0` has no `v` prefix. `VERSION` on that tag is `0.2.0`. There is no `v0.2.0` tag.
- `v0.2.4` through `v0.2.9` are dependency-bump tags. `VERSION` on each is still `0.2.3`.
- `v0.3.1` is the dependency-bump tag after `0.3.0`. `VERSION` on that tag is still `0.3.0`. There is no `0.3.1` product release.

### Upgrade Notes

- Bump to `0.4.1`. No migration and no host API change.
- Hosts that copied the dummy database names should use the new defaults, or keep setting `DB_NAME`.

## [0.4.0] - 2026-10-27

### Breaking

- Requires `recording_studio` >= 6.1.0 and `flat_pack` >= 0.1.315. Development pins Recording Studio tag `v6.1.0` and Flatpack commit `1fcbafe94f8eb118f0a22182f63f5110fcc97a56` (`FlatPack::VERSION` 0.1.319). `view_component` stays >= 4.14 and < 5.
- `RecordingStudioOrderable::Configuration#layout` is the Orderable layout setting. `nil` follows `RecordingStudio.configuration.layout`, then `"recording_studio/default_layout"`. A String is a layout name. `false` renders with no layout. A callable is invoked as `call(controller:)` and returns a String, `nil`, or `false`. Anything else raises `ArgumentError`.
- Orderable controllers call `recording_studio_layout`. `RecordingStudio::UsesDefaultLayout` and `layout "recording_studio/default_layout"` are gone.
- The overview sets `content_for :title` and `content_for :subtitle`. Back and close use `flat_pack_page_nav`. `recording_studio_page_nav` is gone. Cards use `background:`, `border:`, or `shadow:`.

### Upgrade Notes

- Bump to `0.4.0`. No migration.
- Require Recording Studio 6.1.0 or newer and Flatpack 0.1.315 or newer before booting.
- Remove `include RecordingStudio::UsesDefaultLayout` from host controllers. Set `RecordingStudio.configuration.layout` for every gem whose own layout is nil, or set `RecordingStudioOrderable.configuration.layout` when Orderable screens should differ.
- Rewrite copied views that call `recording_studio_page_nav` or `FlatPack::Card::Component.new(style:)`.
- `recording_studio.orderable.home.title` is no longer rendered. The heading is `page_title`.
- Sibling position writes, Accessible and resolver checks, and `reordered` event metadata are unchanged.

## [0.3.0] - 2026-10-13

### Added

- English Rails I18n keys under `recording_studio.orderable.*` for the mounted overview page (`config/locales/en.yml`). Every `t()` call passes an English `default:` so a host locale without a fallback never shows "translation missing".
- Host English override coverage: test-only fixture `test/dummy/test/locales/orderable_host_override.en.yml` loaded via `I18n.backend.load_translations` (no `I18n.load_path` mutation) plus a real-page assert.
- Always-loaded boot-order guard `test/dummy/config/locales/recording_studio_orderable_host.en.yml` for the rarely shown `home.body_after` key (engine overview only; not the dummy root happy path), with a render assert.
- Locale regression: every `lib/**/*.rb` file must not mention `i18n.load_path` / `I18n.load_path`.
- Render-level asserts that the overview page English matches main for titles, subtitle, and body copy.

### Upgrade Notes

- Bump to `0.3.0`. No migration.
- English hosts need no change. Copy `recording_studio.orderable.home.*` into host locale files when translating.
- Hosts override by defining the same nested keys in their own `config/locales`.
- Generator CLI text, `ArgumentError` / `InvalidChild` messages, configuration load errors, icon/style tokens, and stored recording names stay untranslated.

## [0.2.3] - 2026-10-01

### Added
- `RecordingStudioOrderable::InvalidChild` when `move!` or `append!` is given a recording that is not an eligible direct child

### Changed
- `reorder!`, `move!`, and `append!` lock the parent recording while reading siblings, writing positions, and logging the reorder event
- Dummy Tailwind `@source` paths also scan `/usr/local/lib/ruby/gems`, so Flatpack utilities compile when Bundler uses Ruby's default gem home

### Upgrade Notes
- Explicit `move!` and `append!` no longer ignore unknown or ineligible recordings. Bulk `reorder!` still ignores stale and ineligible ids.
- No schema changes.

## [0.2.2] - 2026-09-07

### Added
- `recording_studio_orderable_append!` moves an eligible child to the end of the sibling list. Hosts no longer compute `to_index` for append.

### Upgrade Notes
- No host or schema changes. `recording_studio_orderable_move!` and `recording_studio_orderable_reorder!` are unchanged.
- To append, call `parent.recording_studio_orderable_append!(child, actor: current_user)` instead of `move!` with the last index.

## [0.2.1] - 2026-09-02

Cloud Agent Builds match Recording Studio Billing v0.9.13. Skills fetch at Build.

### Added
- `.cursor/environment.json` runs `.cursor/install.sh` and `.cursor/start.sh`
- `.cursor/install.sh` provisions a cold image. On a warm snapshot it skips apt, ruby-build, db:prepare, and tailwind when Ruby, bundle, and Postgres are already usable. A skippable provision failure does not fail the Build. Fetch-skills always runs last
- `.cursor/fetch-skills.sh` downloads recording-studio skills and plugin rules. It never clones the plugin or vendors `SKILL.md`
- `.cursor/start.sh` starts PostgreSQL on each environment boot
- [Cursor skills in Cloud Agents](docs/cursor-skills.md)

### Fixed
- Dummy Tailwind `@source` paths now scan `vendor/bundle` RecordingStudio views and Flatpack `.rb` / `.erb` components so host CSS includes button, table, card, and page-nav utilities

### Upgrade Notes
- No host or schema changes. Rebuild the Cloud Agent environment with Draft off so Build loads the pack

## [0.2.0] - 2026-08-21

### Breaking
- Replaced `RecordingStudio::RecordingStudioOrder` snapshot recordables, named lists, and owner-scoped order trees with sibling position on `recording_studio_recordings`
- Enablement is now `include RecordingStudio::Capabilities::Orderable.to(**opts)` on parent recordables. The `OrderableRecordable` / `recording_studio_order_group` DSL is gone
- Runtime dependency is now RecordingStudio `~> 4.1` (tested with `4.1.0`). `recording_studio_accessible` is no longer a required gem dependency
- Required Ruby is `>= 3.3`

### Added
- `recording_studio_orderable_position` column and sibling reorder APIs on `RecordingStudio::Recording`
- Optional `log_event!` reorder history on the parent recording
- Dummy app on Recording Studio core default layout and Flatpack

### Removed
- `RecordingStudioOrder` recordable, mounted named-list product surface, and committed coverage artifacts

### Upgrade Notes
- Host apps must move to RecordingStudio `~> 4.1` with this gem
- Enable Orderable on parent recordables with `RecordingStudio::Capabilities::Orderable.to(allows: [...])`
- Run `bin/rails generate recording_studio_orderable:migrations` and `bin/rails db:migrate`
- Do not keep or migrate snapshot order recordables; sibling position is the supported model

## [0.1.1] - 2026-04-28

### Changed
- Bumped the dummy app FlatPack dependency from `0.1.2` to `0.1.33` and pinned it by tag in `test/dummy/Gemfile`

## [0.1.0] - 2025-12-04

### Added
- Initial release
- Rails mountable engine structure
- PostgreSQL with UUID primary keys support
- TailwindCSS v4 integration
- GitHub Codespaces devcontainer configuration
- Docker Compose setup with PostgreSQL and Redis
- Install generator for host applications
- Comprehensive README and documentation
- Basic test suite with Minitest

[Unreleased]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.13.0...HEAD
[0.13.0]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.12.4...v0.13.0
[0.12.4]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.12.3...v0.12.4
[0.12.3]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.12.2...v0.12.3
[0.12.2]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.12.1...v0.12.2
[0.12.1]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.12.0...v0.12.1
[0.12.0]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.11.1...v0.12.0
[0.11.1]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.11.0...v0.11.1
[0.7.1]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.7.0...v0.7.1
[0.7.0]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.6.0...v0.7.0
[0.6.0]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.5.0...v0.6.0
[0.5.0]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.4.9...v0.5.0
[0.4.9]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.4.8...v0.4.9
[0.4.8]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.4.7...v0.4.8
[0.4.7]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.4.6...v0.4.7
[0.4.6]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.4.5...v0.4.6
[0.4.5]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.4.4...v0.4.5
[0.4.4]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.4.3...v0.4.4
[0.4.3]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.4.2...v0.4.3
[0.4.2]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.4.1...v0.4.2
[0.4.1]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.4.0...v0.4.1
[0.4.0]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.3.1...v0.4.0
[0.3.0]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.2.3...v0.3.0
[0.2.3]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.2.2...v0.2.3
[0.2.2]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.2.1...v0.2.2
[0.2.1]: https://github.com/bowerbird-app/RecordingStudio_orderable/compare/v0.2.0...v0.2.1
[0.2.0]: https://github.com/bowerbird-app/RecordingStudio_orderable/releases/tag/0.2.0
[0.1.1]: https://github.com/bowerbird-app/RecordingStudio_orderable/releases/tag/v0.1.1
[0.1.0]: https://github.com/bowerbird-app/RecordingStudio_orderable/releases/tag/v0.1.0
