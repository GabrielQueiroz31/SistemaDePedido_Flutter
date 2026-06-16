import 'package:flutter/material.dart';

import '../controllers/carrinho_controller.dart';
import '../controllers/pedido_controller.dart';
import '../models/item_pedido_model.dart';
import '../models/pedido_model.dart';

// Tela que mostra os itens adicionados ao carrinho.
class CarrinhoView extends StatefulWidget {
  const CarrinhoView({super.key});

  @override
  State<CarrinhoView> createState() => _CarrinhoViewState();
}

class _CarrinhoViewState extends State<CarrinhoView> {
  // Controllers usados para carrinho e pedidos.
  final CarrinhoController _carrinhoController = CarrinhoController.instance;
  final PedidoController _pedidoController = PedidoController();

  // Acesso rapido aos itens do carrinho.
  List<ItemPedidoModel> get _itens => _carrinhoController.itens;

  String _formatarPreco(double valor) {
    // Formata valores com virgula decimal.
    return valor.toStringAsFixed(2).replaceAll('.', ',');
  }

  Future<void> _finalizarPedido() async {
    // Impede finalizar pedido sem itens.
    if (_itens.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('O carrinho está vazio!')));
      return;
    }

    // Confirma se o usuario deseja finalizar.
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Finalizar Pedido'),
          content: const Text('Deseja realmente finalizar o pedido?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text('Finalizar'),
            ),
          ],
        );
      },
    );

    if (confirmar != true) {
      return;
    }

    // Calcula o total e cria o pedido finalizado.
    final total = _carrinhoController.calcularTotal();

    final pedido = PedidoModel(
      data: DateTime.now().toString(),
      total: total,
      status: 'Finalizado',
    );

    await _pedidoController.finalizarPedido(pedido: pedido, itens: _itens);

    // Limpa o carrinho apos salvar o pedido.
    _carrinhoController.limparCarrinho();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pedido finalizado com sucesso!')),
    );

    setState(() {});
  }

  void _removerItem(int index) {
    // Remove um item especifico do carrinho.
    _carrinhoController.removerItem(index);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Item removido do carrinho!')));

    setState(() {});
  }

  Widget _mensagemCarrinhoVazio() {
    // Mensagem exibida quando o carrinho nao tem itens.
    return const Center(
      child: Text('Carrinho vazio.', style: TextStyle(fontSize: 18)),
    );
  }

  Widget _cardItem(ItemPedidoModel item, int index) {
    // Card com detalhes de cada item do carrinho.
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(
          item.nomeProduto,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          'Quantidade: ${item.quantidade}\n'
          'Preço unitário: R\$ ${_formatarPreco(item.precoUnitario)}\n'
          'Subtotal: R\$ ${_formatarPreco(item.subtotal)}',
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete),
          onPressed: () {
            _removerItem(index);
          },
        ),
      ),
    );
  }

  Widget _rodapeTotal() {
    // Rodape com total do carrinho e botao de finalizar.
    final total = _carrinhoController.calcularTotal();

    return Column(
      children: [
        const Divider(),

        Text(
          'Total: R\$ ${_formatarPreco(total)}',
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            icon: const Icon(Icons.check),
            label: const Text('Finalizar Pedido'),
            style: ElevatedButton.styleFrom(padding: const EdgeInsets.all(16)),
            onPressed: _finalizarPedido,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final itens = _itens;

    return Scaffold(
      appBar: AppBar(title: const Text('Carrinho'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: itens.isEmpty
            ? _mensagemCarrinhoVazio()
            : Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: itens.length,
                      itemBuilder: (context, index) {
                        final item = itens[index];
                        return _cardItem(item, index);
                      },
                    ),
                  ),

                  _rodapeTotal(),
                ],
              ),
      ),
    );
  }
}
