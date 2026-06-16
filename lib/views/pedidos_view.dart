import 'package:flutter/material.dart';

import '../controllers/pedido_controller.dart';
import '../models/item_pedido_model.dart';
import '../models/pedido_model.dart';

// Tela que lista os pedidos ja finalizados.
class PedidosView extends StatefulWidget {
  const PedidosView({super.key});

  @override
  State<PedidosView> createState() => _PedidosViewState();
}

class _PedidosViewState extends State<PedidosView> {
  // Controller responsavel pelas operacoes de pedidos.
  final PedidoController _pedidoController = PedidoController();

  // Lista de pedidos exibida na tela.
  List<PedidoModel> _pedidos = [];

  @override
  void initState() {
    super.initState();
    _carregarPedidos();
  }

  Future<void> _carregarPedidos() async {
    // Busca os pedidos salvos no banco.
    final pedidos = await _pedidoController.listarPedidos();

    setState(() {
      _pedidos = pedidos;
    });
  }

  String _formatarPreco(double valor) {
    // Formata valores monetarios.
    return valor.toStringAsFixed(2).replaceAll('.', ',');
  }

  String _formatarData(String data) {
    // Tenta converter a data salva para um formato mais legivel.
    final dateTime = DateTime.tryParse(data);

    if (dateTime == null) {
      return data;
    }

    final dia = dateTime.day.toString().padLeft(2, '0');
    final mes = dateTime.month.toString().padLeft(2, '0');
    final ano = dateTime.year.toString();

    final hora = dateTime.hour.toString().padLeft(2, '0');
    final minuto = dateTime.minute.toString().padLeft(2, '0');

    return '$dia/$mes/$ano às $hora:$minuto';
  }

  Future<void> _excluirPedido(PedidoModel pedido) async {
    // Remove o pedido e seus itens do banco.
    await _pedidoController.excluirPedido(pedido.id!);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Pedido excluído com sucesso!')),
    );

    _carregarPedidos();
  }

  Future<void> _confirmarExclusao(PedidoModel pedido) async {
    // Pede confirmacao antes de excluir o pedido.
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Excluir pedido'),
          content: Text('Deseja excluir o pedido #${pedido.id}?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                _excluirPedido(pedido);
              },
              child: const Text('Excluir'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _abrirDetalhesPedido(PedidoModel pedido) async {
    // Carrega e mostra os itens do pedido selecionado.
    final itens = await _pedidoController.listarItensDoPedido(pedido.id!);

    if (!mounted) return;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Pedido #${pedido.id}'),
          content: SizedBox(
            width: double.maxFinite,
            child: itens.isEmpty
                ? const Text('Nenhum item encontrado neste pedido.')
                : ListView.builder(
                    shrinkWrap: true,
                    itemCount: itens.length,
                    itemBuilder: (context, index) {
                      final item = itens[index];

                      return _itemDetalhePedido(item);
                    },
                  ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Fechar'),
            ),
          ],
        );
      },
    );
  }

  Widget _itemDetalhePedido(ItemPedidoModel item) {
    // Linha com os detalhes de um item do pedido.
    return ListTile(
      title: Text(item.nomeProduto),
      subtitle: Text(
        'Quantidade: ${item.quantidade}\n'
        'Unitário: R\$ ${_formatarPreco(item.precoUnitario)}\n'
        'Subtotal: R\$ ${_formatarPreco(item.subtotal)}',
      ),
    );
  }

  Widget _mensagemListaVazia() {
    // Mensagem exibida quando nao existem pedidos.
    return const Center(
      child: Text(
        'Nenhum pedido finalizado ainda.',
        style: TextStyle(fontSize: 18),
      ),
    );
  }

  Widget _cardPedido(PedidoModel pedido) {
    // Card principal de cada pedido.
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(
          'Pedido #${pedido.id}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          'Data: ${_formatarData(pedido.data)}\n'
          'Status: ${pedido.status}\n'
          'Total: R\$ ${_formatarPreco(pedido.total)}',
        ),
        isThreeLine: true,
        onTap: () {
          _abrirDetalhesPedido(pedido);
        },
        trailing: IconButton(
          icon: const Icon(Icons.delete),
          onPressed: () {
            _confirmarExclusao(pedido);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pedidos Finalizados'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _pedidos.isEmpty
            ? _mensagemListaVazia()
            : ListView.builder(
                itemCount: _pedidos.length,
                itemBuilder: (context, index) {
                  final pedido = _pedidos[index];
                  return _cardPedido(pedido);
                },
              ),
      ),
    );
  }
}
