# EcoBogotá Meta

[Versión en español](./README.md)

EcoBogotá development workspace. It does not contain the applications: it holds the scripts that clone them and the shared docs. Code lives in [eco-bogota-web](https://github.com/FraVelz/eco-bogota-web), [eco-bogota-api](https://github.com/FraVelz/eco-bogota-api), and [eco-bogota-app](https://github.com/FraVelz/eco-bogota-app).

| | |
| --- | --- |
| Autor | [Fravelz](https://github.com/FraVelz) |
| Licencia | This repository does not include a license file. |

## Stack

- Shell
- The child repos bring their own stack (Next.js, NestJS, Flutter)

## Base layout

Repository skeleton. Inner files change; these pieces stay.

```text
docs/       shared documentation
setup.sh    clones web, api, and app
dev.sh      local start
run.sh      local start
```

## Run

```bash
./setup.sh
./dev.sh
```
