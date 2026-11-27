# Integração MySQL — Etapa 6

## Estado da implementação

A aplicação possui três DAOs integrados ao `LocadoraService`:

- `ClienteDAO`: inserir, buscar, listar, atualizar e excluir clientes.
- `VeiculoDAO`: inserir, buscar, listar, atualizar dados cadastrais, alterar status e excluir veículos.
- `ContratoDAO`: listar histórico, abrir locações e registrar devoluções.

Com `ROTA_SEGURA_USAR_MYSQL=true`, clientes, veículos e contratos são carregados do MySQL. Cadastros e alterações são persistidos pelos DAOs. A abertura de locação bloqueia a linha do veículo (`SELECT ... FOR UPDATE`) e grava contrato/status na mesma transação. A devolução fecha o contrato e libera o veículo na mesma transação. Erros provocam `ROLLBACK`.

A edição dos dados cadastrais de um veículo não modifica seu status operacional. O status é controlado pelas operações de manutenção, locação e devolução. Na inicialização, inconsistências entre contratos ativos e veículos ocupados impedem que o sistema carregue um estado contraditório.

Os arquivos `.dat` antigos são preservados como cópia da origem; o modo MySQL não os utiliza como fonte de gravação.

## 1. Banco de dados

1. Abra o MySQL Workbench e conecte ao servidor.
2. Execute `database/rota_segura.sql`.
3. Confirme o schema `rota_segura` e as tabelas `clientes`, `veiculos` e `contratos`.

O script cria tabelas caso não existam. Ele não apaga registros nem importa arquivos `.dat`.

## 2. MySQL Connector/J

O projeto usa JDBC padrão (`java.sql`), mas precisa do driver Connector/J em tempo de execução.

1. Baixe o MySQL Connector/J na página oficial: https://dev.mysql.com/downloads/connector/j/.
2. Extraia o pacote e localize o arquivo `.jar`.
3. No Eclipse, clique com o botão direito no projeto → **Build Path → Configure Build Path**.
4. Em **Libraries**, clique em **Add External JARs...**, selecione o `.jar` e aplique.

O `.jar` não é distribuído no ZIP para que seja possível utilizar uma versão atual compatível com o MySQL instalado.

## 3. Variáveis de ambiente

Não coloque a senha no código-fonte.

Para executar `MainGUI`, configure na aba **Run Configurations → Environment**:

| Variável | Valor |
|---|---|
| `ROTA_SEGURA_DB_USER` | usuário do MySQL, por exemplo `root` |
| `ROTA_SEGURA_DB_PASSWORD` | senha atual do MySQL |
| `ROTA_SEGURA_USAR_MYSQL` | `true` |

Para executar `TesteConexaoMySQL`, `TesteIntegracaoMySQL` ou `MigradorDadosMySQL`, configure as duas variáveis de credenciais. A variável `ROTA_SEGURA_USAR_MYSQL` só é necessária para a inicialização da aplicação principal.

## 4. Diagnóstico somente leitura

Execute `com.rotasegura.main.TesteIntegracaoMySQL` com as credenciais configuradas. Ele confirma o schema, verifica as três tabelas, carrega os dados pelos DAOs e confere CPFs/placas duplicados e consistência entre contratos ativos e veículos ocupados. Não insere, atualiza nem exclui dados.

Resultado esperado: `TESTE DE INTEGRACAO MYSQL OK (somente leitura).`

Também é possível executar `database/consultas_validacao.sql` no Workbench. As consultas de inconsistência devem retornar zero linhas.

## 5. Migração dos arquivos `.dat`

A migração controlada está em `com.rotasegura.migracao.MigradorDadosMySQL`.

1. Faça cópia de segurança da pasta `data/`.
2. Execute o migrador sem argumentos para simular. Nenhum dado é gravado.
3. A importação real usa o argumento `--executar` e exige que as três tabelas estejam vazias.
4. Clientes, veículos e contratos são importados em uma única transação. Em caso de falha, ocorre `ROLLBACK`.
5. Os arquivos `.dat` originais são preservados.

Não execute novamente `--executar` em tabelas preenchidas. O migrador cancela para evitar duplicidade; não apaga nem mescla registros existentes.

## 6. Testes funcionais

Com `MainGUI` iniciado no modo MySQL, use dados fictícios e siga `docs/VALIDACAO_FINAL_MYSQL.md`. Teste cadastro/edição de clientes, cadastro/edição de veículos, manutenção, locação, tentativa de locação duplicada, devolução, relatórios e reinicialização.

A compilação e os testes automatizados locais não substituem os testes contra o servidor MySQL instalado no computador de execução. O diagnóstico somente leitura e os testes funcionais devem ser executados nesse ambiente.
