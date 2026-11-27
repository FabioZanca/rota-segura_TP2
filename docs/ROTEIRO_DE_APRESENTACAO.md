# Roteiro sugerido para apresentar o Rota Segura

Use este roteiro como apoio e adapte-o às exigências do professor.

## 1. Apresentação do problema

Explique que o sistema organiza o cadastro de clientes, a frota de veículos e o processo de locação/devolução.

## 2. Organização do código

Apresente os pacotes `model`, `service`, `gui`, `exception`, `util` e `main`. Explique a responsabilidade de cada camada e destaque que a integração DAO/MySQL ainda está planejada para a última etapa.

## 3. Conceitos de orientação a objetos

- Encapsulamento: atributos privados e métodos de acesso/validação.
- Herança: `Popular`, `Sedan` e `SUV` derivam de `Veiculo`.
- Polimorfismo: cada categoria fornece seus próprios cálculos de diária, seguro e manutenção.
- Exceções: erros de validação e indisponibilidade são tratados por classes específicas.

## 4. Demonstração do sistema

1. Cadastrar um cliente fictício.
2. Cadastrar um veículo.
3. Abrir uma locação.
4. Mostrar que o veículo fica ocupado.
5. Finalizar a devolução e mostrar que o veículo fica disponível.
6. Exibir o comprovante e o relatório.

## 5. Testes

Mostre a execução de `TesteRapido`, `TesteTransacoesLocacao` e `TesteRelatorio`. Explique que os testes usam diretórios temporários para não alterar os dados locais do sistema.

## 6. Próxima evolução

Explique que a etapa final prevista é implementar os DAOs, integrar o MySQL, criar transações JDBC e migrar a persistência dos arquivos `.dat`.
