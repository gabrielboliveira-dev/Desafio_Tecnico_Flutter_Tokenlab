# Desafio Técnico: App de Filmes (Tokenlab)

## Contexto

Este é um aplicativo de desafio técnico desenvolvido em Flutter para a Tokenlab. O objetivo é consumir a API do **The Movie Database (TMDb)** para buscar e exibir filmes populares em uma grade e, em seguida, mostrar uma tela de detalhes ao selecionar um filme.

O foco é demonstrar uma arquitetura limpa e escalável em Flutter, gerenciamento de estado para múltiplas telas (lista e detalhes) e navegação.

## 🚀 Requisitos Funcionais

1.  **Tela Principal (Grade):**
    * Buscar a lista de filmes "Populares" da API do TMDb.
    * Exibir os filmes em uma `GridView` (grade) mostrando o pôster de cada filme.
    * Controlar os estados de `loading` (carregamento) e `error` (erro).
2.  **Navegação:**
    * Ao tocar em um pôster na grade, o usuário deve ser levado para uma nova tela (Tela de Detalhes).
    * Devemos passar o `ID` do filme selecionado para a próxima tela.
3.  **Tela de Detalhes:**
    * Usar o `ID` recebido para buscar os detalhes completos do filme em um endpoint separado.
    * Exibir o pôster do filme, título, nota (rating) e a sinopse (overview).
    * Controlar os estados de `loading` e `error` *desta tela* de forma independente.

## 🛠️ Tecnologias Utilizadas

* **Flutter (SDK)**: Framework principal para a UI.
* **Dart**: Linguagem de programação.
* **http**: Pacote para realizar as chamadas de API (HTTP).
* **Provider**: Para gerenciamento de estado.
* **The Movie Database (TMDb) API**: Fonte dos dados.

## 🎯 Objetivos de Aprendizado (Clean Architecture & SOLID)

* **Arquitetura Limpa:** Consolidar a separação das camadas `Domain`, `Data` e `Presentation`.
* **Gerenciamento de Estado (Múltiplas Telas):** Usar *múltiplos Providers* (`MovieGridProvider` e `MovieDetailsProvider`), cada um com sua própria responsabilidade (aderindo ao **SRP**).
* **Navegação (Routing):** Lidar com `Navigator.push` e a passagem de argumentos (o `movie_id`) entre telas.
* **Consumo de Múltiplos Endpoints:** Um para a lista (`/popular`) e outro para os detalhes (`/movie/{id}`).
* **UI Complexa:** Implementação de `GridView.builder` e composição de layouts.

## Endpoints da API (TMDb)

A API do TMDb requer uma `api_key` em todas as requisições.

| Método | URI | Descrição |
| :--- | :--- | :--- |
| `GET` | `https://api.themoviedb.org/3/movie/popular` | Lista filmes populares. |
| `GET` | `https://api.themoviedb.org/3/movie/{movie_id}` | Busca os detalhes de um filme. |

**URL Base das Imagens:**
O TMDb retorna apenas o *caminho* da imagem (ex: `/poster.jpg`). Precisamos prefixar esta URL:
`https://image.tmdb.org/t/p/w500`
