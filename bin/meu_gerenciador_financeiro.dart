
import 'dart:io';

import 'package:meu_gerenciador_financeiro/gerenciador_financeiro.dart';
import 'package:meu_gerenciador_financeiro/movimentacao.dart';

final gerenciador = GerenciadorFinanceiro();

// Formatar valores em reais
String formatarMoeda(num valor) {
  return 'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';
}

// Receber informações do usuário
String lerTexto(String mensagem) {
  stdout.write(mensagem);
  return stdin.readLineSync()?.trim() ?? '';
}

// Receber e validar valores
double lerValor() {
  while (true) {
    final entrada = lerTexto('Digite o valor: ')
        .replaceAll(',', '.');

    try {
      final valor = double.parse(entrada);

      if (valor.isFinite && valor > 0) {
        return valor;
      }

      print('Digite um valor positivo e finito.');
    } catch (e) {
      print('Valor inválido! Digite apenas números.');
    }
  }
}

// Cadastrar receita ou despesa
void cadastrarMovimentacao() {
  print('\n===== REGISTRAR MOVIMENTAÇÃO =====');
  print('1 - Receita (Venda)');
  print('2 - Despesa (Compra ou gasto)');

  final opcao = lerTexto('Escolha o tipo: ');

  String tipo;

  if (opcao == '1') {
    tipo = 'receita';
  } else if (opcao == '2') {
    tipo = 'despesa';
  } else {
    print('Opção inválida!');
    return;
  }

  final descricao = lerTexto('Descrição: ');
  final valor = lerValor();

  print('\nCategorias sugeridas:');
  print('Vendas, Ingredientes, Embalagens, Energia, Transporte');

  final categoria = lerTexto('Categoria: ');

  try {
    gerenciador.cadastrar(
      descricao: descricao,
      valor: valor,
      tipo: tipo,
      categoria: categoria,
    );

    print('\nMovimentação cadastrada com sucesso!');
  } catch (e) {
    print('\nErro: $e');
  }
}

// Consultar todas as movimentações
void consultarMovimentacoes() {
  print('\n===== MOVIMENTAÇÕES DA DOCERIA =====');

  final movimentacoes = gerenciador.listar();

  if (movimentacoes.isEmpty) {
    print('Nenhuma movimentação cadastrada.');
    return;
  }

  for (final m in movimentacoes) {
    print('''
--------------------------------
ID: ${m.id}
Descrição: ${m.descricao}
Valor: ${formatarMoeda(m.valor)}
Tipo: ${m.tipo}
Categoria: ${m.categoria}
--------------------------------''');
  }
}

// Filtrar movimentações
void filtrarMovimentacoes() {
  print('\n===== FILTRAR MOVIMENTAÇÕES =====');
  print('1 - Filtrar por tipo');
  print('2 - Filtrar por categoria');

  final opcao = lerTexto('Escolha: ');

  List<Movimentacao> resultado;

  if (opcao == '1') {
    final tipo = lerTexto('Digite receita ou despesa: ')
        .toLowerCase();

    if (tipo != 'receita' && tipo != 'despesa') {
      print('Tipo inválido!');
      return;
    }

    resultado = gerenciador.filtrarPorTipo(tipo);
  } else if (opcao == '2') {
    final categoria = lerTexto('Digite a categoria: ');

    if (categoria.isEmpty) {
      print('Categoria não pode ficar vazia.');
      return;
    }

    resultado = gerenciador.filtrarPorCategoria(categoria);
  } else {
    print('Opção inválida!');
    return;
  }

  if (resultado.isEmpty) {
    print('Nenhuma movimentação encontrada.');
    return;
  }

  for (final m in resultado) {
    print('''
ID: ${m.id}
Descrição: ${m.descricao}
Valor: ${formatarMoeda(m.valor)}
Tipo: ${m.tipo}
Categoria: ${m.categoria}
--------------------------------''');
  }
}

// Remover movimentação
void removerMovimentacao() {
  print('\n===== REMOVER MOVIMENTAÇÃO =====');

  final entrada = lerTexto('Digite o ID da movimentação: ');
  final id = int.tryParse(entrada);

  if (id == null || id <= 0) {
    print('Identificador inválido!');
    return;
  }

  final removida = gerenciador.remover(id);

  if (removida) {
    print('Movimentação removida com sucesso!');
  } else {
    print('Movimentação não encontrada.');
  }
}

// Consultar resumo financeiro
Future<void> consultarResumo() async {
  print('\nCarregando resumo financeiro...');

  try {
    final resumo = await gerenciador.resumoFinanceiro();

    final receitas = resumo['receitas'] as double;
    final despesas = resumo['despesas'] as double;
    final saldo = resumo['saldo'] as double;

    final gastos = resumo['gastosPorCategoria']
        as Map<String, double>;

    print('\n========== RESUMO DA DOCERIA ==========');
    print('Total de receitas: ${formatarMoeda(receitas)}');
    print('Total de despesas: ${formatarMoeda(despesas)}');
    print('Saldo disponível: ${formatarMoeda(saldo)}');

    print('\n========== GASTOS POR CATEGORIA ==========');

    if (gastos.isEmpty) {
      print('Nenhuma despesa cadastrada.');
    } else {
      gastos.forEach((categoria, valor) {
        print('$categoria: ${formatarMoeda(valor)}');
      });
    }

    print('========================================');
  } catch (e) {
    print('Erro ao calcular resumo: $e');
  }
}

// Menu principal
Future<void> main() async {
  print('''
========================================
              DOCE CONTROLE
          GERENCIADOR FINANCEIRO
========================================
       Bem-vindo à nossa doceria!
   Controle suas vendas e suas despesas.
========================================
''');

  bool executando = true;

  while (executando) {
    print('''
========== MENU PRINCIPAL ==========
1 - Registrar receita ou despesa
2 - Consultar movimentações
3 - Filtrar movimentações
4 - Remover movimentação
5 - Consultar resumo financeiro
6 - Sair
====================================
''');

    final opcao = lerTexto('Escolha uma opção: ');

    switch (opcao) {
      case '1':
        cadastrarMovimentacao();
        break;

      case '2':
        consultarMovimentacoes();
        break;

      case '3':
        filtrarMovimentacoes();
        break;

      case '4':
        removerMovimentacao();
        break;

      case '5':
        await consultarResumo();
        break;

      case '6':
        print('\nObrigado por utilizar o Doce Controle!');
        print('Volte sempre!');
        executando = false;
        break;

      default:
        print('\nOpção inválida! Tente novamente.');
    }
  }
}
