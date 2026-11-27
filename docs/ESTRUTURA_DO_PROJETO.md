# Estrutura do projeto

O projeto Eclipse fica na pasta raiz, identificada por `.project` e `.classpath`. Os fontes Java ficam em `rota-segura/src/main/java`, caminho configurado como pasta de origem no `.classpath`.

## Pacotes

| Pacote | Responsabilidade |
|---|---|
| `com.rotasegura.model` | Entidades e regras próprias de Cliente, Veiculo, categorias e Contrato. |
| `com.rotasegura.service` | Casos de uso da locadora e persistência atual em arquivos `.dat`. |
| `com.rotasegura.gui` | Interface Swing, telas internas e modelos de tabelas. |
| `com.rotasegura.exception` | Exceções específicas das validações e operações do domínio. |
| `com.rotasegura.util` | Utilitários e preparação de conexão JDBC. |
| `com.rotasegura.main` | Entradas do programa e classes de testes executáveis. |

## Fluxo atual da aplicação

1. `MainGUI` inicializa a interface Swing e cria o `LocadoraService`.
2. `LocadoraService` aplica as regras de negócio e coordena clientes, veículos e contratos.
3. `PersistenciaService` carrega e grava os dados locais em `data/`.
4. As telas Swing chamam os serviços; não devem conter regras de persistência ou SQL diretamente.

## Arquivos importantes

- `.project`: identificação do projeto Eclipse.
- `.classpath`: JRE, pasta de fontes e diretório de saída.
- `database/rota_segura.sql`: script inicial de criação do banco futuro.
- `data/`: dados locais e documentos gerados durante a execução.
- `compilar_e_executar.sh`: script de compilação e inicialização localizado dentro de `rota-segura/`.

## Estado da arquitetura

As camadas Model, Service e View estão presentes. A camada DAO ainda não foi implementada. A classe `ConexaoMySQL` não significa que a aplicação esteja integrada ao banco: no estado atual, o fluxo principal continua usando `PersistenciaService` e arquivos `.dat`.
