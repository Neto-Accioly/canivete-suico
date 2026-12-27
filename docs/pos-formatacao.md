# Usar o Canivete depois de formatar o PC

Projeto experimental encerrado em 26/12/2026. Material preservado como referência, sem manutenção prometida. Consulte as [conclusões](encerramento.md).

O Canivete ajuda a reconstruir o laboratório de estudos. Não formata o Windows, restaura backups, configura contas ou recupera credenciais. Mantenha uma cópia do repositório e dos seus projetos em backup separado antes da formatação.

## Primeiro acesso

Depois de concluir a configuração do Windows, obtenha a cópia do repositório. Pode usar o ZIP do GitHub quando Git ainda não estiver disponível. Extraia o projeto inteiro; a pasta `config` precisa acompanhar `scripts`.

Abra **Windows PowerShell 5.1** na pasta extraída e execute:

```powershell
.\scripts\canivete.ps1
```

Se a política de execução bloquear o arquivo e você já revisou a origem da cópia, pode iniciar somente esse processo com:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\canivete.ps1
```

Isso vale para o processo aberto, sem alterar a política persistente. Não exige instalar Pester para usar a ferramenta. Respeite as políticas administrativas do seu computador.

## Reconstruir por etapas

1. Escolha **Diagnosticar**. Localização e versão são indícios distintos; erros de consulta não autorizam reinstalação.
2. Escolha **Preparar ambiente** e simule o perfil `essencial`, ou selecione nomes específicos. O perfil também inclui dependências de projeto: elas são orientadas em seu contexto, sem instalação global pela fila.
3. Revise o plano. Para começar com o núcleo do laboratório, selecione `Git, VS Code, Node.js LTS`. O modo padrão é AUTOMATICO; o instalador ainda exige autorização por pacote.
4. Se decidir aplicar, digite `PREPARAR` e leia as confirmações seguintes. Autorizar o menu não aceita automaticamente contratos nem autoriza todos os pacotes.
5. Se houver pendência, pare e consulte o resumo no terminal. A fila pode ter concluído itens anteriores. Não existe rollback automático.
6. Depois de uma instalação, abra novo terminal e repita o diagnóstico. Para retomar, simule novamente a seleção: a ferramenta reconsulta o estado, sem confiar em um log antigo.
7. Acrescente Java, ferramentas de API e bancos somente quando forem úteis ao próximo estudo. Não precisa instalar todo o catálogo.

No menu, deixe Perfil vazio para escolher nomes separados por vírgula. `T` seleciona todo o catálogo para planejamento; Enter ou `Q` cancela. A mesma seleção é reutilizada ao solicitar aplicação. A seleção por números continua disponível ao chamar `instalar.ps1` diretamente sem seleção.

## O que recebe aplicação e o que exige procedimento separado

| Grupo | Tratamento nesta versão |
| --- | --- |
| Git, VS Code, Node.js LTS, JDK 21 e demais IDs com política revisada | Fila WinGet com confirmações, versão exata e bloqueios; instalação real ainda não validada pelo QA |
| Aplicativos gráficos como IntelliJ, Postman e Insomnia | Política de pacote quando habilitada; verificação funcional manual permanece necessária e pode interromper a fila |
| Maven, Mockoon e Allure | Planejamento e referência oficial no catálogo; não há aplicação automática revisada nesta versão |
| MySQL/MongoDB Server e serviços | Preparação manual separada; preservar dados, backups, contas e configuração; fila bloqueia servidores |
| Playwright, Cypress, TypeScript, ESLint, Prettier e bibliotecas Maven | Dependências do projeto, sem instalação global pela fila |
| Pester | Módulo separado; necessário para desenvolver/testar o Canivete, não para usar o menu |
| Docker | Adiado |

O catálogo é a fonte dos métodos e referências oficiais. O [guia do usuário](guia-usuario.md) detalha saídas, falhas e retomada. Autenticação em GitHub, extensões do editor, senhas de bancos, licenças, dados e configurações pessoais são etapas separadas.

## Começar os estudos

Use **Criar projeto** para escolher a pasta final e o tipo `pasta` ou `playwright-typescript`. O padrão do menu prepara somente estrutura, sem solicitar npm. Arquivos diferentes exigem aprovação individual. Não são gerados cenários, Page Objects ou assertions.

Uma estrutura pronta não comprova que as dependências estejam instaladas. O compilador `tsc` vem de `typescript`; preserve essa distinção ao investigar mensagens de compilação. Não execute `npx` por tentativa para resolver uma dependência ausente sem revisar qual pacote será usado.

## Aceitação após formatação

Este roteiro foi revisado documentalmente. Não foi executado em um Windows recém-formatado. Fila real, contratos/UAC, reinício e funcionamento das aplicações permanecem NAO_EXECUTADO em validação independente. A aprovação dos testes MOCKADO não certifica o computador preparado.
