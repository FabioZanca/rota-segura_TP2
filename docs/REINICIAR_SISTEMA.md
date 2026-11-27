# Reiniciar o Rota Segura do zero

Esta versao foi preparada para iniciar sem os registros locais de exemplo.
Os arquivos `clientes.dat`, `veiculos.dat`, `contratos.dat` e comprovantes TXT
antigos foram removidos da pasta `data/`. O sistema recriara os arquivos `.dat`
quando novos registros forem salvos.

## Se o sistema estiver usando MySQL

1. Abra o MySQL Workbench e conecte-se ao servidor usado pelo Rota Segura.
2. Abra `database/RESETAR_BANCO.sql`.
3. Leia o aviso no inicio do arquivo. O script apaga todos os clientes, veiculos
e contratos do banco `rota_segura`.
4. Execute o script somente se deseja mesmo apagar esses dados.
5. Confira a ultima consulta: `clientes`, `veiculos` e `contratos` devem mostrar
   total `0`.
6. Reinicie o Rota Segura.

O arquivo SQL nao foi executado nesta preparacao: ele precisa ser executado no
MySQL instalado no computador do usuario.

## Se o sistema estiver usando persistencia local (.dat)

Use esta pasta do projeto preparada sem os arquivos `.dat` antigos. Nao copie
novamente os arquivos antigos para `data/`. Ao iniciar, as listas comecam vazias.

## Observacao

A limpeza nao apaga as tabelas nem altera a estrutura do banco. Ela remove apenas
os registros das tres tabelas de dados. Recomenda-se guardar uma copia do ZIP
original caso queira recuperar os registros antigos.
