# Validação final da integração MySQL

Este roteiro valida a integração no computador em que o MySQL Server e o Eclipse estão instalados. Os testes automatizados locais não conseguem acessar o servidor MySQL do usuário; por isso, a execução deste roteiro no ambiente real é necessária.

## 1. Pré-requisitos

- MySQL Server iniciado.
- Schema `rota_segura` criado por `database/rota_segura.sql`.
- Migração executada com sucesso, conforme informado pelo usuário.
- MySQL Connector/J adicionado ao Build Path do projeto Eclipse.
- Variáveis de ambiente configuradas na execução Java:
  - `ROTA_SEGURA_DB_USER`
  - `ROTA_SEGURA_DB_PASSWORD`
  - `ROTA_SEGURA_USAR_MYSQL=true` (somente para `MainGUI`).

Não coloque a senha no código-fonte nem em arquivos versionados.

## 2. Diagnóstico somente leitura

Execute `com.rotasegura.main.TesteIntegracaoMySQL` com `ROTA_SEGURA_DB_USER` e `ROTA_SEGURA_DB_PASSWORD` configuradas. Essa classe:

- confirma conexão com o schema `rota_segura`;
- confirma as tabelas `clientes`, `veiculos` e `contratos`;
- carrega os registros por meio dos três DAOs;
- verifica duplicidade de CPFs/placas e consistência entre contratos ativos e veículos ocupados;
- apresenta as quantidades encontradas.

O diagnóstico é somente leitura: não insere, altera ou exclui registros.

Resultado esperado ao final: `TESTE DE INTEGRACAO MYSQL OK (somente leitura).`

## 3. Consultas de integridade

Abra `database/consultas_validacao.sql` no Workbench e execute. As três consultas de inconsistência devem retornar zero linhas:

- veículo ocupado sem contrato ativo;
- contrato ativo cujo veículo não está ocupado;
- mais de um contrato ativo para o mesmo veículo.

## 4. Testes funcionais no sistema

Execute `com.rotasegura.main.MainGUI` com as três variáveis de ambiente. Use registros de teste fictícios e anote o identificador dos registros criados.

### Clientes

1. Cadastre um cliente fictício válido.
2. Feche e reabra a tela ou atualize a listagem; confirme que ele continua presente.
3. Edite telefone/e-mail e confirme a alteração no Workbench.
4. Exclua somente se não houver contrato relacionado.

### Veículos

1. Cadastre um veículo fictício disponível.
2. Coloque-o em manutenção e confirme o status no Workbench.
3. Libere-o e confirme o status `DISPONIVEL`.
4. Edite marca/modelo/ano/quilometragem e confirme que a edição cadastral preserva o status operacional.

### Locação e devolução

1. Abra uma locação para um cliente e veículo fictícios disponíveis.
2. Confirme a inclusão do contrato ativo e o status `OCUPADO` do veículo.
3. Tente abrir outra locação para o mesmo veículo; a operação deve ser recusada.
4. Registre a devolução com data válida.
5. Confirme `ativo = 0`, a data/valores finais e o status `DISPONIVEL`.

### Relatórios e reinicialização

1. Confira contratos ativos e fechados.
2. Confira o faturamento realizado e o detalhamento dos contratos fechados.
3. Feche e reabra o programa em modo MySQL.
4. Confirme que os registros e estados continuam iguais.

## 5. Observações importantes

- `TesteIntegracaoMySQL` não altera o banco.
- Os testes funcionais com cadastros e locações alteram o banco. Use dados fictícios e faça backup antes.
- Não execute novamente `MigradorDadosMySQL --executar` em tabelas preenchidas. O migrador recusa tabelas não vazias para evitar duplicação.
- A aplicação não atualiza nem remove automaticamente os arquivos `.dat`; eles permanecem como cópia da origem da migração.
- A edição cadastral de veículo não deve mudar seu status. O status é controlado pelas operações de locação/devolução e manutenção.
