
import 'movimentacao.dart';

class GerenciadorFinanceiro {
  final List<Movimentacao> _movimentacoes = [];

  int _proximoId = 1;

  List<Movimentacao> get movimentacoes =>
      List.unmodifiable(_movimentacoes);

  // Cadastrar receita ou despesa
  void cadastrar({
    required String descricao,
    required double valor,
    required String tipo,
    required String categoria,
  }) {
    if (descricao.trim().isEmpty) {
      throw Exception('A descrição não pode ficar vazia.');
    }

    if (categoria.trim().isEmpty) {
      throw Exception('A categoria não pode ficar vazia.');
    }

    if (!valor.isFinite || valor <= 0) {
      throw Exception('O valor deve ser positivo e finito.');
    }

    final tipoFormatado = tipo.trim().toLowerCase();

    if (tipoFormatado != 'receita' &&
        tipoFormatado != 'despesa') {
      throw Exception('Tipo inválido.');
    }

    final movimentacao = Movimentacao(
      id: _proximoId++,
      descricao: descricao.trim(),
      valor: valor,
      tipo: tipoFormatado,
      categoria: categoria.trim(),
    );

    _movimentacoes.add(movimentacao);
  }

  // Listar todas as movimentações
  List<Movimentacao> listar() {
    return List.unmodifiable(_movimentacoes);
  }

  // Filtrar movimentações por tipo
  List<Movimentacao> filtrarPorTipo(String tipo) {
    return _movimentacoes
        .where((m) => m.tipo == tipo.toLowerCase().trim())
        .toList();
  }

  // Filtrar movimentações por categoria
  List<Movimentacao> filtrarPorCategoria(String categoria) {
    return _movimentacoes
        .where((m) =>
            m.categoria.toLowerCase() ==
            categoria.trim().toLowerCase())
        .toList();
  }

  // Remover movimentação pelo identificador
  bool remover(int id) {
    final quantidadeAnterior = _movimentacoes.length;

    _movimentacoes.removeWhere((m) => m.id == id);

    return _movimentacoes.length < quantidadeAnterior;
  }

  // Calcular resumo financeiro
  Future<Map<String, dynamic>> resumoFinanceiro() async {
    await Future.delayed(const Duration(seconds: 2));

    double totalReceitas = 0;
    double totalDespesas = 0;

    final Map<String, double> gastosPorCategoria = {};

    for (final movimentacao in _movimentacoes) {
      if (movimentacao.tipo == 'receita') {
        totalReceitas += movimentacao.valor;
      } else {
        totalDespesas += movimentacao.valor;

        gastosPorCategoria[movimentacao.categoria] =
            (gastosPorCategoria[movimentacao.categoria] ?? 0) +
                movimentacao.valor;
      }
    }

    return {
      'receitas': totalReceitas,
      'despesas': totalDespesas,
      'saldo': totalReceitas - totalDespesas,
      'gastosPorCategoria': gastosPorCategoria,
    };
  }
}
