import 'package:flutter/material.dart';

import '../controllers/carrinho_controller.dart';
import 'cadastro_produto_view.dart';
import 'menu_view.dart';
import 'carrinho_view.dart';
import 'pedidos_view.dart';
import '../main.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    final quantidadeItens =
        CarrinhoController.instance.itens.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sistema de Pedidos'),
        centerTitle: true,

        actions: [
          ValueListenableBuilder(
            valueListenable: temaEscuro,
            builder: (context, darkMode, child) {
              return IconButton(
                tooltip: darkMode
                    ? 'Modo Claro'
                    : 'Modo Escuro',
                icon: Icon(
                  darkMode
                      ? Icons.light_mode
                      : Icons.dark_mode,
                ),
                onPressed: () {
                  temaEscuro.value =
                      !temaEscuro.value;
                },
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.storefront,
                size: 50,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              'Bem-vindo ao Sistema de Recebimento de Pedidos',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Gerencie produtos, pedidos e carrinho de compras de forma simples.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(
                      Icons.bar_chart,
                      size: 40,
                      color: Theme.of(context).colorScheme.primary,
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Resumo do Sistema',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      '$quantidadeItens item(ns) no carrinho',
                      style: const TextStyle(
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            _botaoMenu(
              context: context,
              titulo: 'Cadastrar Produto',
              icone: Icons.inventory_2,
              tela: const CadastroProdutoView(),
            ),

            _botaoMenu(
              context: context,
              titulo: 'Menu de Produtos',
              icone: Icons.restaurant_menu,
              tela: const MenuView(),
            ),

            _botaoMenu(
              context: context,
              titulo: 'Carrinho ($quantidadeItens)',
              icone: Icons.shopping_cart,
              tela: const CarrinhoView(),
            ),

            _botaoMenu(
              context: context,
              titulo: 'Pedidos Finalizados',
              icone: Icons.receipt_long,
              tela: const PedidosView(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _botaoMenu({
    required BuildContext context,
    required String titulo,
    required IconData icone,
    required Widget tela,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      child: ElevatedButton.icon(
        icon: Icon(icone),
        label: Text(titulo),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(
            vertical: 18,
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => tela,
            ),
          );

          if (mounted) {
            setState(() {});
          }
        },
      ),
    );
  }
}