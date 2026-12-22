# CN45 Plugins

Plugin source for [Noctalia](https://noctalia.dev) v5, available in the
Noctalia plugin menu under the source `cn45-plugins`
(`https://github.com/Suparman45/cn45-plugins`).

## Plugins

| Plugin | ID | Description |
| --- | --- | --- |
| [cn45-security](cn45-security/) | `suparman45/cn45-security` | Arch/CachyOS hardening, scanning and maintenance from a Noctalia panel (pkexec). |

## Layout

Each plugin is a top-level directory named after the part of its id after the
`/`, and `catalog.toml` indexes every plugin so Noctalia can list and
compatibility-check them without cloning the whole repository.
