# 🎤 ARA 4484 · Curador · Poesia falada e slam

[![CI](https://github.com/allyxzs/ara4484/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4484/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4484/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4484/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4484/)

## Sobre
Agent local-first e trilíngue para **Poesia falada e slam** no papel de **Curador**. Explore tradições, etiqueta e ideias econômicas.

- 🎤 Notas de performance
- 🎤 Peça de três minutos
- 🎤 Teste de microfone
- 🎤 Retorno do público

## Print
![ARA 4484 screenshot](docs/screenshot.png)

## Demonstração
![ARA 4484 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Ferramenta educativa: não reproduz textos protegidos além de citações breves que você mesmo adicionar.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara4484.cr` with specs in `spec/ara4484_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
