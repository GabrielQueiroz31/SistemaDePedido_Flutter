import 'package:flutter/material.dart';

import '../controllers/produto_controller.dart';
import '../models/produto_model.dart';

class CadastroProdutoView extends StatefulWidget {
  const CadastroProdutoView({super.key});

  @override
  State<CadastroProdutoView> createState() => _CadastroProdutoViewState();
}

class _CadastroProdutoViewState extends State<CadastroProdutoView> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _descricaoController = TextEditingController();
  final TextEditingController _precoController = TextEditingController();

  String? _categoriaSelecionada;

  final ProdutoController _produtoController = ProdutoController();

  // FIX 1: método _salvarProduto estava faltando — o código estava solto fora de qualquer função
  Future<void> _salvarProduto() async {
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
        const SnackBar(
          content: Text('Produto cadastrado com sucesso!'),
        ),
      );

      _limparCampos();
    }
  }

  void _limparCampos() {
    _nomeController.clear();
    _descricaoController.clear();
    _precoController.clear();

    setState(() {
      _categoriaSelecionada = null;
    });
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _descricaoController.dispose();
    _precoController.dispose();
    super.dispose();
  }

  String? _validarCampoObrigatorio(String? valor) {
    if (valor == null || valor.trim().isEmpty) {
      return 'Campo obrigatório';
    }
    return null;
  }

  String? _validarPreco(String? valor) {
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

  // FIX 2: @override duplicado removido
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cadastrar Produto'),
        centerTitle: true,
      ),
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

              // FIX 3: campo de preço estava declarado mas ausente no formulário
              TextFormField(
                controller: _precoController,
                decoration: const InputDecoration(
                  labelText: 'Preço',
                  border: OutlineInputBorder(),
                ),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: _validarPreco,
              ),

              const SizedBox(height: 12),

              DropdownButtonFormField<String>(
                value: _categoriaSelecionada,
                decoration: const InputDecoration(
                  labelText: 'Categoria',
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Lanches',
                    child: Text('Lanches'),
                  ),
                  DropdownMenuItem(
                    value: 'Bebidas',
                    child: Text('Bebidas'),
                  ),
                  DropdownMenuItem(
                    value: 'Sobremesas',
                    child: Text('Sobremesas'),
                  ),
                  DropdownMenuItem(
                    value: 'Combos',
                    child: Text('Combos'),
                  ),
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

              // FIX 4: TextFormField com _categoriaController (variável inexistente)
              // removido — era duplicata inválida do DropdownButtonFormField acima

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