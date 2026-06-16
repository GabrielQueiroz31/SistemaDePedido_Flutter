# Sistema de Recebimento de Pedidos

## 1. Introdução

### 1.1 Finalidade

O Sistema de Recebimento de Pedidos é uma aplicação mobile desenvolvida em Flutter com o objetivo de auxiliar no gerenciamento de pedidos, permitindo o cadastro de produtos, controle de carrinho de compras e registro de pedidos finalizados.

### 1.2 Escopo

O sistema possibilita que o usuário:

* Cadastre produtos em um menu.
* Consulte os produtos cadastrados.
* Adicione produtos ao carrinho de compras.
* Defina a quantidade desejada para cada item.
* Visualize o valor total da compra.
* Finalize pedidos.
* Consulte pedidos finalizados.
* Armazene dados localmente utilizando SQLite.

### 1.3 Público-Alvo

O sistema é destinado para fins acadêmicos, servindo como demonstração prática dos conceitos de desenvolvimento mobile utilizando Flutter e persistência de dados local.

---

## 2. Descrição Geral

### 2.1 Visão do Produto

O aplicativo foi desenvolvido para simular o funcionamento básico de um sistema de recebimento de pedidos, oferecendo uma interface simples e intuitiva para gerenciamento de produtos e pedidos.

### 2.2 Tecnologias Utilizadas

* Flutter
* Dart
* SQLite
* sqflite
* path

### 2.3 Arquitetura

O projeto foi organizado seguindo o padrão MVC (Model-View-Controller), separando responsabilidades entre interface, regras de negócio e manipulação de dados.

---

## 3. Requisitos Funcionais

### RF01 – Cadastro de Produtos

O sistema deve permitir o cadastro de produtos contendo:

* Nome
* Descrição
* Preço
* Categoria

### RF02 – Consulta de Produtos

O sistema deve permitir a visualização de todos os produtos cadastrados.

### RF03 – Exclusão de Produtos

O sistema deve permitir a remoção de produtos cadastrados.

### RF04 – Controle de Carrinho

O sistema deve permitir:

* Adicionar produtos ao carrinho.
* Definir a quantidade desejada.
* Visualizar os itens adicionados.
* Remover itens do carrinho.

### RF05 – Cálculo de Valores

O sistema deve calcular automaticamente:

* Subtotal por item.
* Valor total do pedido.

### RF06 – Finalização de Pedidos

O sistema deve permitir a confirmação e finalização de pedidos.

### RF07 – Histórico de Pedidos

O sistema deve armazenar e exibir os pedidos finalizados.

### RF08 – Dashboard

O sistema deve exibir informações resumidas na tela inicial, incluindo a quantidade de itens presentes no carrinho.

### RF09 – Persistência de Dados

O sistema deve armazenar as informações localmente utilizando SQLite.

### RF10 – Alternância de Tema

O sistema deve permitir alternar entre tema claro e tema escuro.

---

## 4. Requisitos Não Funcionais

### RNF01 – Usabilidade

A interface deve ser simples, intuitiva e de fácil utilização.

### RNF02 – Desempenho

As operações de cadastro, consulta e finalização de pedidos devem ocorrer de forma rápida e responsiva.

### RNF03 – Portabilidade

O sistema deve ser compatível com dispositivos Android que suportem aplicações Flutter.

### RNF04 – Manutenibilidade

O código deve ser organizado seguindo a arquitetura MVC para facilitar futuras manutenções e expansões.

---

## 5. Estrutura do Projeto

```txt
lib/
├── controllers/
│   ├── produto_controller.dart
│   ├── pedido_controller.dart
│   └── carrinho_controller.dart
│
├── database/
│   └── database_helper.dart
│
├── models/
│   ├── produto_model.dart
│   ├── pedido_model.dart
│   ├── item_pedido_model.dart
│   └── item_carrinho_model.dart
│
├── views/
│   ├── home_view.dart
│   ├── cadastro_produto_view.dart
│   ├── menu_view.dart
│   ├── carrinho_view.dart
│   └── pedidos_view.dart
│
└── main.dart
```

---

## 6. Interface do Sistema

O aplicativo possui as seguintes telas:

* Tela Inicial (Dashboard)
* Tela de Cadastro de Produtos
* Tela de Menu de Produtos
* Tela de Carrinho de Compras
* Tela de Pedidos Finalizados

---

## 7. Procedimento de Execução

### 7.1 Clonar o Repositório

```bash
git clone https://github.com/GabrielQueiroz31/SistemaDePedido_Flutter.git
```

### 7.2 Acessar o Diretório

```bash
cd sistema_recebimento_pedidos
```

### 7.3 Instalar Dependências

```bash
flutter pub get
```

### 7.4 Executar o Projeto

```bash
flutter run
```

---

## 8. Objetivo Acadêmico

Este projeto foi desenvolvido como atividade prática da disciplina de Desenvolvimento Mobile, com o objetivo de aplicar conceitos relacionados a:

* Desenvolvimento de aplicações Flutter.
* Navegação entre telas.
* Programação Orientada a Objetos.
* Persistência de dados com SQLite.
* Arquitetura MVC.
* Manipulação de listas e formulários.
* Gerenciamento de pedidos e carrinho de compras.

---

## 9. Autor

**Gabriel Gomes de Queiroz**
