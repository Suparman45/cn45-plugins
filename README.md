# CN45 Plugins

Plugin source for [Noctalia](https://noctalia.dev) v5.

## Plugins

| Plugin | ID | Description |
| --- | --- | --- |
| [cn45-security](cn45-security/) | `suparman45/cn45-security` | Arch/CachyOS hardening, scanning and maintenance from a Noctalia panel (pkexec). |

## Install from Noctalia

1. In Noctalia open **Settings → Plugins → Add source** and add this git repository:

   ```sh
   noctalia msg plugins source add cn45-plugins git https://github.com/Suparman45/cn45-plugins
   ```

2. Update the source (also happens automatically):

   ```sh
   noctalia msg plugins update cn45-plugins
   ```

3. Toggle the plugin on in **Settings → Plugins**, or:

   ```sh
   noctalia msg plugins enable suparman45/cn45-security
   ```

4. Some plugins ship root-owned helper files. Run their `install.sh` once as a
   normal user; see the plugin's README for details.

## Layout

Each plugin is a top-level directory named after the part of its id after the
`/`, and `catalog.toml` indexes every plugin so Noctalia can list and
compatibility-check them without cloning the whole repository.
