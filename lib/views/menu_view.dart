import 'package:flutter/material.dart';

import '../controllers/carrinho_controller.dart';
import '../controllers/produto_controller.dart';
import '../models/produto_model.dart';

// Tela que lista os produtos cadastrados.
class MenuView extends StatefulWidget {
  const MenuView({super.key});

  @override
  State<MenuView> createState() => _MenuViewState();
}

class _MenuViewState extends State<MenuView> {
  // Controllers usados para produtos e carrinho.
  final ProdutoController _produtoController = ProdutoController();
  final CarrinhoController _carrinhoController = CarrinhoController.instance;

  // Lista de produtos exibida na tela.
  List<ProdutoModel> _produtos = [];

  @override
  void initState() {
    super.initState();
    _carregarProdutos();
  }

  Future<void> _carregarProdutos() async {
    // Busca os produtos salvos no banco.
    final produtos = await _produtoController.listarProdutos();

    if (!mounted) return;

    setState(() {
      _produtos = produtos;
    });
  }

  Future<void> _abrirDialogQuantidade(ProdutoModel produto) async {
    // Quantidade escolhida para adicionar ao carrinho.
    int quantidade = 1;

    await showDialog<int>(
      context: context,
      builder: (dialogContext) {
        final TextEditingController quantidadeController =
            TextEditingController(text: '1');

        return AlertDialog(
          title: Text(produto.nome),
          content: StatefulBuilder(
            builder: (context, setDialogState) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () {
                      if (quantidade > 1) {
                        // Diminui a quantidade, sem deixar ficar menor que 1.
                        setDialogState(() {
                          quantidade--;
                        });
                      }
                    },
                    icon: const Icon(Icons.remove),
                  ),
                  Text(
                    quantidade.toString(),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      // Aumenta a quantidade escolhida.
                      setDialogState(() {
                        quantidade++;
                      });
                    },
                    icon: const Icon(Icons.add),
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                final quantidadeDigitada = int.tryParse(
                  quantidadeController.text,
                );

                if (quantidadeDigitada == null || quantidadeDigitada <= 0) {
                  Navigator.of(dialogContext).pop(0);
                  return;
                }

                Navigator.of(dialogContext).pop(quantidade);
              },
              child: const Text('Adicionar'),
            ),
          ],
        );
      },
    );

    if (!mounted) return;

    if (quantidade <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Digite uma quantidade válida')),
      );
      return;
    }

    // Adiciona o produto ao carrinho com a quantidade escolhida.
    _carrinhoController.adicionarProduto(produto, quantidade);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Produto adicionado ao carrinho!')),
    );
  }

  String _formatarPreco(double valor) {
    // Formata o preco no padrao brasileiro.
    return valor.toStringAsFixed(2).replaceAll('.', ',');
  }

  Future<void> _excluirProduto(ProdutoModel produto) async {
    // Remove o produto do banco de dados.
    await _produtoController.excluirProduto(produto.id!);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Produto excluído com sucesso!')),
    );

    _carregarProdutos();
  }

  Future<void> _confirmarExclusao(ProdutoModel produto) async {
    // Pede confirmacao antes de excluir.
    final confirmar = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Excluir produto'),
          content: Text('Deseja excluir o produto "${produto.nome}"?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false);
              },
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(true);
              },
              child: const Text('Excluir'),
            ),
          ],
        );
      },
    );

    if (confirmar == true) {
      _excluirProduto(produto);
    }
  }

  Widget _mensagemListaVazia() {
    // Mensagem exibida quando nao existem produtos.
    return const Center(
      child: Text(
        'Nenhum produto cadastrado ainda.',
        style: TextStyle(fontSize: 18),
      ),
    );
  }

  Widget _cardProduto(ProdutoModel produto) {
    // Card com as informacoes e acoes do produto.
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              produto.nome,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(produto.descricao),
            const SizedBox(height: 6),
            Text(
              'Categoria: ${produto.categoria}',
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 6),
            Text(
              'R\$ ${_formatarPreco(produto.preco)}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.add_shopping_cart),
                    label: const Text('Adicionar'),
                    onPressed: () {
                      _abrirDialogQuantidade(produto);
                    },
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () {
                    _confirmarExclusao(produto);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Menu de Produtos'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _produtos.isEmpty
            ? _mensagemListaVazia()
            : ListView.builder(
                itemCount: _produtos.length,
                itemBuilder: (context, index) {
                  final produto = _produtos[index];
                  return _cardProduto(produto);
                },
              ),
      ),
    );
  }
}
