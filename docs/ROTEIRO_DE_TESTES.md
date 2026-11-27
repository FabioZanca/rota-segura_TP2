# Roteiro de testes do Rota Segura

Use dados fictícios. Faça backup da pasta `data/` antes de qualquer teste manual com os dados locais.

## Testes automatizados

Execute individualmente pelo Eclipse (**Run As → Java Application**):

1. `TesteRapido`
2. `TesteTransacoesLocacao`
3. `TesteRelatorio`
4. `TesteReconstrucaoContrato`
5. `TesteMigracaoDados`
6. `TesteIntegracaoMySQL` (somente leitura; exige Connector/J e variáveis de ambiente do banco)

Critério esperado: cada classe termina com sua mensagem de sucesso e sem `AssertionError` ou exceção não tratada.

## Testes manuais da interface

Para validar a integração real, execute `MainGUI` com `ROTA_SEGURA_USAR_MYSQL=true` e siga também `VALIDACAO_FINAL_MYSQL.md`. Não marque um teste de banco como aprovado apenas pela compilação local.

### Clientes
- [ ] Cadastrar cliente com dados válidos.
- [ ] Tentar CPF inválido e CPF repetido.
- [ ] Tentar telefone e e-mail inválidos.
- [ ] Pesquisar por nome e CPF, inclusive com acentos/maiúsculas.
- [ ] Editar um cliente e confirmar atualização da tabela.
- [ ] Tentar excluir cliente com contrato no histórico e confirmar bloqueio.

### Veículos
- [ ] Cadastrar um veículo de cada categoria: Popular, Sedan e SUV.
- [ ] Tentar placa duplicada e quilometragem inválida.
- [ ] Pesquisar, ordenar a tabela e editar um veículo.
- [ ] Colocar veículo em manutenção e liberá-lo.
- [ ] Tentar excluir veículo com contrato no histórico e confirmar bloqueio.

### Locações e devoluções
- [ ] Abrir locação com cliente e veículo disponível.
- [ ] Tentar locar novamente um veículo ocupado.
- [ ] Tentar datas inexistentes ou invertidas.
- [ ] Conferir os valores previstos de diária, seguro, manutenção e total.
- [ ] Finalizar devolução com data válida.
- [ ] Conferir mudança do status do veículo e encerramento do contrato.
- [ ] Abrir e exportar comprovante.

### Relatórios e persistência
- [ ] Conferir contratos fechados e contratos ativos em seções separadas.
- [ ] Conferir faturamento por categoria.
- [ ] Exportar TXT e comparar com o texto exibido.
- [ ] Fechar e abrir o programa e confirmar que os dados continuam disponíveis no MySQL.

## Registro dos resultados

Para cada teste manual, anote: data, cenário, resultado esperado, resultado obtido e evidência (captura de tela ou mensagem). Não marque um teste como aprovado sem executá-lo no Eclipse.

> Os testes automatizados existentes não substituem a validação visual e funcional manual em seu computador.
