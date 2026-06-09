import '../models/item_pedido_model.dart';
import '../models/produto_model.dart';

class CarrinhoController {
  static final CarrinhoController instance = CarrinhoController._init();

  CarrinhoController._init();

  final List<ItemPedidoModel> _itens = [];

  List<ItemPedidoModel> get itens => _itens;

  void adicionarProduto(ProdutoModel produto, int quantidade) {
    final index = _itens.indexWhere(
      (item) => item.produtoId == produto.id,
    );

    if (index >= 0) {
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
    _itens.removeAt(index);
  }

  void limparCarrinho() {
    _itens.clear();
  }

  double calcularTotal() {
    double total = 0;

    for (ItemPedidoModel item in _itens) {
      total += item.subtotal;
    }

    return total;
  }
}