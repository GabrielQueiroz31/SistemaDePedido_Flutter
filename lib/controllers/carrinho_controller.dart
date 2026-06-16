import '../models/item_pedido_model.dart';
import '../models/produto_model.dart';

// Controla os produtos adicionados ao carrinho.
class CarrinhoController {
  // Instancia unica do carrinho durante o uso do app.
  static final CarrinhoController instance = CarrinhoController._init();

  CarrinhoController._init();

  // Lista interna com os itens escolhidos.
  final List<ItemPedidoModel> _itens = [];

  List<ItemPedidoModel> get itens => _itens;

  void adicionarProduto(ProdutoModel produto, int quantidade) {
    // Verifica se o produto ja existe no carrinho.
    final index = _itens.indexWhere((item) => item.produtoId == produto.id);

    if (index >= 0) {
      // Atualiza a quantidade do item existente.
      final itemExistente = _itens[index];

      final novaQuantidade = itemExistente.quantidade + quantidade;

      _itens[index] = ItemPedidoModel(
        produtoId: itemExistente.produtoId,
        nomeProduto: itemExistente.nomeProduto,
        quantidade: novaQuantidade,
        precoUnitario: itemExistente.precoUnitario,
        subtotal: itemExistente.precoUnitario * novaQuantidade,
      );
    } else {
      // Adiciona um novo item ao carrinho.
      _itens.add(
        ItemPedidoModel(
          produtoId: produto.id!,
          nomeProduto: produto.nome,
          quantidade: quantidade,
          precoUnitario: produto.preco,
          subtotal: produto.preco * quantidade,
        ),
      );
    }
  }

  void removerItem(int index) {
    // Remove o item pela posicao na lista.
    _itens.removeAt(index);
  }

  void limparCarrinho() {
    // Remove todos os itens do carrinho.
    _itens.clear();
  }

  double calcularTotal() {
    // Soma os subtotais de todos os itens.
    double total = 0;

    for (ItemPedidoModel item in _itens) {
      total += item.subtotal;
    }

    return total;
  }
}
