# Ingot starter application

A new application on the Ingot framework: a route, a controller,
two Blade views and the error pages. Clone it, then:

```sh
./anvil framework:install   # fetch the framework pinned in framework.lock into vendor/
cp .env.example .env
touch database/database.sqlite   # the SQLite database DB:: uses (git-ignored)
./anvil serve               # build, then serve http://127.0.0.1:8000
```

Working on the framework at the same time? Build against a checkout instead
of `vendor/`: `FRAMEWORK=../framework ./anvil serve`.

| Path | |
|---|---|
| `routes/web.s` | the routes: `Route_get "/hello/{name}", WelcomeController, hello, "hello"` |
| `app/Http/Controllers/` | actions, one file per CPU: `Name.arm64.s`, `Name.x86_64.s` |
| `app/Http/Kernel.s` | the global middleware stack: `MIDDLEWARE _http_RedirectTrailingSlash` |
| `app/Providers/AppServiceProvider.*.s` | runs once at boot (`SERVICE_PROVIDER _AppServiceProvider_boot`) |
| `app/View/components.s` | class components (`<x-name>` tags handled in assembly): `BLADE_COMPONENT "greeting", _Component_Greeting, "name"` |
| `database/database.sqlite` | the database (`DB_DATABASE`); try `./anvil tinker --execute="DB::select('select sqlite_version()')"` |
| `database/tables/users.s` | the users the session guard can log in (`USER_PROVIDER`; empty) |
| `resources/views/` | Blade templates, re-read on every request |
| `public/` | static files |
| `lang/<locale>.json` | translations |

`make` builds `bin/ingot-<os>-<arch>` for this machine; `make OS=linux
ARCH=arm64` (or `x86_64`, or `OS=darwin`) cross-builds. Each line above is a
contribution to the framework: leave one out and there is simply none of it.
To link only the framework modules you use, set `MODULES` in the `Makefile`
before the include (e.g. `MODULES = routing view`; default: all — see the
framework's `MODULES.md`). `./anvil test` runs
the smoke tests. Everything else — Blade, sessions, validation, auth, the
`DB` facade and its SQLite engine, collections, configuration — is
documented by the framework and on the Ingot docs site.

## License

Ingot is open-source software licensed under the [MIT license](LICENSE).
