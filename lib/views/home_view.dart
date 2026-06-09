import 'package:flutter/material.dart';

import 'cadastro_produto_view.dart';
import 'menu_view.dart';
import 'carrinho_view.dart';
import 'pedidos_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sistema de Pedidos'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Bem-vindo ao sistema de recebimento de pedidos',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            _botaoMenu(
              context: context,
              titulo: 'Cadastrar Produto',
              icone: Icons.add_box,
              tela: const CadastroProdutoView(),
            ),

            _botaoMenu(
              context: context,
              titulo: 'Ver Menu de Produtos',
              icone: Icons.restaurant_menu,
              tela: const MenuView(),
            ),

            _botaoMenu(
              context: context,
              titulo: 'Carrinho',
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
          padding: const EdgeInsets.all(16),
          textStyle: const TextStyle(fontSize: 16),
        ),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => tela,
            ),
          );
        },
      ),
    );
  }
}