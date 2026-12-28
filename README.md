# 🖼️ ARA 5793 · Guide · Memory Exhibitions

[![CI](https://github.com/allyxzs/ara5793/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5793/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5793/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5793/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5793/)

## About
A local-first, trilingual memory agent for **Memory Exhibitions** in the **Guide** role. Record moments and build the retrospective.

- 🖼️ Memory Exhibitions basics
- 🖼️ Weekly Memory Exhibitions plan
- 🖼️ Memory Exhibitions checklist
- 🖼️ Memory Exhibitions notes

## Screenshot
![ARA 5793 screenshot](docs/screenshot.png)

## Demo
![ARA 5793 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. Educational tool only: keep originals safe and respect privacy and rights over family archives.

## Development
Crystal is the primary language: the tested core lives in `src/ara5793.cr` with specs in `spec/ara5793_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
