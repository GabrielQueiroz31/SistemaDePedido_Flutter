# Aplicativo de Recebimento de Pedidos

Aplicativo mobile desenvolvido em Flutter para realizar o cadastro de produtos de um menu, adicionar itens ao carrinho e finalizar pedidos de forma simples, utilizando SQLite para salvar os dados localmente.

## Funcionalidades

- Cadastro de produtos no menu
- Listagem dos produtos disponíveis
- Adição de produtos ao carrinho
- Seleção de quantidade do produto
- Cálculo do subtotal de cada item
- Cálculo do valor total do pedido
- Finalização de pedidos
- Armazenamento local dos dados com SQLite

## Tecnologias Utilizadas

- Flutter
- Dart
- SQLite
- sqflite
- path

## Estrutura do Projeto

```txt
lib/
├── controllers/
│   ├── produto_controller.dart
│   └── pedido_controller.dart
│
├── database/
│   └── database_helper.dart
│
├── models/
│   ├── produto_model.dart
│   ├── pedido_model.dart
│   └── item_pedido_model.dart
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

## Como Executar o Projeto

1. Clone o repositório:

```bash
git clone 
```

2. Acesse a pasta do projeto:

```bash
cd sistema_recebimento_pedidos
```

3. Instale as dependências:

```bash
flutter pub get
```

4. Execute o projeto:

```bash
flutter run
```

## Sobre o Projeto

O projeto foi desenvolvido como parte de uma atividade de desenvolvimento mobile com Flutter, com foco na criação de aplicações com persistência de dados local utilizando SQLite.

O sistema permite cadastrar produtos, visualizar o menu disponível, adicionar produtos ao carrinho e finalizar pedidos, simulando o funcionamento básico de um aplicativo de recebimento de pedidos.

## Autor

Gabriel Gomes de Queiroz