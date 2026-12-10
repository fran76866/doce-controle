# Doce Controle – Gerenciador Financeiro

Participante: Francilene da Silva Batista

**Trilha:** Desenvolvimento de Mobile

SOBRE O PROJETO:

O Doce Controle é um sistema de gerenciamento financeiro que foi desenvolvido em Dart para uma doceria fictícia. O objetivo é facilitar o controle de receitas e despesas, permitindo acompanhar as movimentações financeiras e consultar o saldo disponível.

FUNCIONALIDADES:

- Cadastro de receitas (vendas).
- Cadastro de despesas (compras e gastos).
- Consulta de todas as movimentações.
- Filtro por tipo de movimentação.
- Filtro por categoria.
- Remoção de movimentações pelo ID.
- Resumo financeiro com total de receitas, despesas e saldo.
- Consulta dos gastos por categoria.
- Validação dos dados informados.

TECNOLOGIAS UTILIZADAS:

- Linguagem Dart.
- Visual Studio Code.
- Terminal.

COMO EXECUTAR O PROJETO:

1. Instale o Dart SDK.
2. Abra a pasta do projeto no Visual Studio Code.
3. Abra o terminal.
4. Execute `dart pub get`.
5. Em seguida, execute `dart run`.

ESTRUTURA DO PROJETO:

- `bin/`: contém o programa principal e o menu interativo.
- `lib/`: contém as classes e a lógica do gerenciamento financeiro.
- `test/`: contém os testes automatizados.

TESTES REALIZADOS:

(X) Se receitas e despesas são cadastradas e listadas corretamente.
(X) Se os filtros por tipo e categoria apresentam os registros esperados.
(X) Se a remoção de uma movimentação atualiza os valores do resumo.
(X) Se o saldo e os gastos por categoria correspondem aos valores cadastrados.
(X) Se a consulta assíncrona apresenta uma mensagem de carregamento antes do resultado.
(X) Se entradas inválidas são tratadas sem interromper a execução.

Também foram executados os seguintes comandos:

(X) `dart analyze`: nenhum problema encontrado.
(X) `dart test`: todos os testes automatizados passaram.

ARMAZENAMENTO:

Os dados são armazenados em memória durante a execução do programa. Ao encerrar o sistema, as movimentações cadastradas são perdidas.

INTELIGENCIA ARTIFICIAL:

A inteligência artificial foi utilizada como apoio durante o desenvolvimento, auxiliando na compreensão da linguagem Dart, na organização do código e na identificação de possíveis erros. O código foi executado, testado e adaptado durante o desenvolvimento do projeto.