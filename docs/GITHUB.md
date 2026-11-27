# Preparar o projeto para o GitHub

Este documento orienta a publicação do código. A criação do repositório remoto deve ser feita pelo proprietário da conta GitHub.

## 1. Revisar os arquivos antes de publicar

- Confira se não há CPF, telefone, e-mail ou outros dados reais de clientes nos arquivos e documentos.
- Não publique os arquivos locais `data/*.dat`, comprovantes ou relatórios gerados. O `.gitignore` já os exclui em operações Git normais.
- Não publique senhas, tokens, arquivos `.env` ou credenciais.
- Mantenha `database/rota_segura.sql`, pois é o script de estrutura inicial do banco.
- Mantenha `.project` e `.classpath` para facilitar a importação no Eclipse.

## 2. Criar o repositório remoto

1. Entre no GitHub e escolha **New repository**.
2. Use um nome, por exemplo `rota-segura`.
3. Escolha público ou privado conforme a orientação do professor.
4. Para evitar conflitos no primeiro envio, crie o repositório vazio, sem README, licença ou `.gitignore` automático.
5. Copie a URL HTTPS ou SSH apresentada pelo GitHub.

## 3. Enviar pelo terminal

Abra o terminal na pasta que contém `.project` e execute:

```bash
git init
git add .
git status
git commit -m "Organiza projeto Rota Segura"
git branch -M main
git remote add origin URL_DO_REPOSITORIO
git push -u origin main
```

Substitua `URL_DO_REPOSITORIO` pela URL copiada do GitHub. Antes do `git commit`, revise a saída de `git status` e confirme que nenhum dado local ou pessoal será enviado.

## 4. Atualizações futuras

```bash
git status
git add .
git commit -m "Descreve a alteracao realizada"
git push
```

## 5. Conferência final

- [ ] Repositório criado com o nome correto.
- [ ] Código-fonte e documentação enviados.
- [ ] `data/*.dat` e documentos gerados não foram enviados.
- [ ] Nenhuma senha, token ou dado pessoal foi publicado.
- [ ] README abre corretamente na página inicial do repositório.
- [ ] Projeto pode ser baixado e importado no Eclipse.

Não inclua credenciais MySQL no código ou no histórico Git. Na etapa de integração, as credenciais devem continuar fora do repositório.
