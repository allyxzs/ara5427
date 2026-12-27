# 🎒 ARA 5427 · Cronista · Rotina Escolar Infantil

[![CI](https://github.com/allyxzs/ara5427/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5427/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5427/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5427/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5427/)

## Sobre
Agent local-first e trilíngue para **Rotina Escolar Infantil** no papel de **Cronista**. Conduza o dia: roteiro, boas-vindas e plano B.

- 🎒 Primeiros passos em rotina escolar infantil
- 🎒 Rotina de rotina escolar infantil
- 🎒 Erros comuns em rotina escolar infantil
- 🎒 Revisão de rotina escolar infantil

## Print
![ARA 5427 screenshot](docs/screenshot.png)

## Demonstração
![ARA 5427 demo](docs/demo.gif)

## Como usar
Abra a página ao vivo, escolha English, Português ou Español (a escolha fica salva) e use as ferramentas da página. Suas entradas são salvas automaticamente neste navegador.

## Privacidade e limites
Tudo roda localmente: os dados ficam no seu navegador (localStorage), sem contas e sem rastreamento. Nenhum dado de crianças sai deste aparelho; conteúdo educativo seguindo segurança infantil.

## Desenvolvimento
Crystal is the primary language: the tested core lives in `src/ara5427.cr` with specs in `spec/ara5427_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
