# Output root

Default: `duo/`.

Resolution order:

1. The path the human names in the request.
2. `duo.config.md` at the workspace root, with `Output root: <path>`.
3. `duo/`.

Replace `duo/` in the skill's paths with the resolved root.

Never delete output files without an explicit yes. Do not assume the root is gitignored; it may be tracked.
`contribution/` is separate and always tracked.
