<h1 align="center">EcoBogotá Meta</h1>

<p align="center">
  <img src="assets/readme-hero.jpg" alt="Banner sobrio de tres carpetas unidas" width="100%">
</p>

<p align="center">Scripts para clonar los otros tres repos. No es un proyecto para enseñar.</p>

No contiene las apps. `setup.sh` clona web, API y app. El código está en esos tres repositorios. El workflow de CI se llama `meta-ci.yml`.

<p align="center">
  <a href="https://github.com/FraVelz/eco-bogota-meta/actions/workflows/meta-ci.yml"><img src="https://github.com/FraVelz/eco-bogota-meta/actions/workflows/meta-ci.yml/badge.svg" alt="Estado de CI"></a>
</p>

<p align="center">
  <a href="https://skillicons.dev">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://skillicons.dev/icons?i=bash,git&theme=dark&perline=6">
      <source media="(prefers-color-scheme: light)" srcset="https://skillicons.dev/icons?i=bash,git&theme=light&perline=6">
      <img alt="Bash, Git" src="https://skillicons.dev/icons?i=bash,git&perline=6">
    </picture>
  </a>
</p>

## ✨ Características

- `setup.sh` clona eco-bogota-web, eco-bogota-api y eco-bogota-app.
- `dev.sh` y `run.sh` arrancan el entorno local.
- No es una pieza que se muestre sola.

> [!NOTE]
> Este repo no trae el mapa ni la API. Si faltan las otras carpetas, `setup.sh` es el paso.

## 🛠️ Tecnologías

- **Shell** — los tres scripts de la raíz.
- **Git** — clona los otros repos.

## 🚀 Inicio rápido

```bash
./setup.sh
./dev.sh
```

> [!IMPORTANT]
> El badge de CI apunta a `meta-ci.yml`, no a un `ci.yml` que aquí no existe.

## 📖 Uso

`./run.sh` es el otro arranque local, al lado de `./dev.sh`.

> [!TIP]
> Para ver el piloto, entra a eco-bogota-web y eco-bogota-api. Esta carpeta solo los junta.

## 🤝 Contribuir

> [!CAUTION]
> No lo pongas en una lista de proyectos. Es el andamio para clonar los otros tres.

Repositorio de [FraVelz](https://github.com/FraVelz).

## 📄 Licencia

Este repositorio no incluye un archivo de licencia.
