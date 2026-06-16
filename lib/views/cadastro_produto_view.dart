import 'package:flutter/material.dart';

import '../controllers/produto_controller.dart';
import '../models/produto_model.dart';

// Tela usada para cadastrar novos produtos.
class CadastroProdutoView extends StatefulWidget {
  const CadastroProdutoView({super.key});

  @override
  State<CadastroProdutoView> createState() => _CadastroProdutoViewState();
}

class _CadastroProdutoViewState extends State<CadastroProdutoView> {
  // Chave usada para validar o formulario.
  final _formKey = GlobalKey<FormState>();

  // Controllers dos campos de texto.
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _descricaoController = TextEditingController();
  final TextEditingController _precoController = TextEditingController();

  // Categoria selecionada no dropdown.
  String? _categoriaSelecionada;

  // Controller responsavel por salvar produtos.
  final ProdutoController _produtoController = ProdutoController();

  Future<void> _salvarProduto() async {
    // Valida os campos antes de salvar.
    if (_formKey.currentState!.validate()) {
      final produto = ProdutoModel(
        nome: _nomeController.text,
        descricao: _descricaoController.text,
        preco: double.parse(_precoController.text.replaceAll(',', '.')),
        categoria: _categoriaSelecionada!,
      );

      await _produtoController.cadastrarProduto(produto);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Produto cadastrado com sucesso!')),
      );

      _limparCampos();
    }
  }

  void _limparCampos() {
    // Limpa todos os campos depois do cadastro.
    _nomeController.clear();
    _descricaoController.clear();
    _precoController.clear();

    setState(() {
      _categoriaSelecionada = null;
    });
  }

  @override
  void dispose() {
    // Libera os controllers ao fechar a tela.
    _nomeController.dispose();
    _descricaoController.dispose();
    _precoController.dispose();
    super.dispose();
  }

  String? _validarCampoObrigatorio(String? valor) {
    // Verifica se o campo foi preenchido.
    if (valor == null || valor.trim().isEmpty) {
      return 'Campo obrigatório';
    }
    return null;
  }

  String? _validarPreco(String? valor) {
    // Verifica se o preco foi informado corretamente.
    if (valor == null || valor.trim().isEmpty) {
      return 'Informe o preço';
    }

    final preco = double.tryParse(valor.replaceAll(',', '.'));

    if (preco == null) {
      return 'Digite um preço válido';
    }

    if (preco <= 0) {
      return 'O preço deve ser maior que zero';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastrar Produto'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nomeController,
                decoration: const InputDecoration(
                  labelText: 'Nome do produto',
                  border: OutlineInputBorder(),
                ),
                validator: _validarCampoObrigatorio,
              ),

              const SizedBox(height: 12),

              TextFormField(
                controller: _descricaoController,
                decoration: const InputDecoration(
                  labelText: 'Descrição',
                  border: OutlineInputBorder(),
                ),
                validator: _validarCampoObrigatorio,
              ),

              const SizedBox(height: 12),

              // Campo para informar o preco do produto.
              TextFormField(
                controller: _precoController,
                decoration: const InputDecoration(
                  labelText: 'Preço',
                  border: OutlineInputBorder(),
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: _validarPreco,
              ),

              const SizedBox(height: 12),

              // Lista de categorias disponiveis.
              DropdownButtonFormField<String>(
                initialValue: _categoriaSelecionada,
                decoration: const InputDecoration(
                  labelText: 'Categoria',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: 'Lanches', child: Text('Lanches')),
                  DropdownMenuItem(value: 'Bebidas', child: Text('Bebidas')),
                  DropdownMenuItem(
                    value: 'Sobremesas',
                    child: Text('Sobremesas'),
                  ),
                  DropdownMenuItem(value: 'Combos', child: Text('Combos')),
                ],
                onChanged: (value) {
                  setState(() {
                    _categoriaSelecionada = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Selecione uma categoria';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text('Salvar Produto'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                  ),
                  onPressed: _salvarProduto,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
