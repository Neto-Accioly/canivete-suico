# Guia do Canivete Suíço

Projeto experimental encerrado em 26/12/2026. Material preservado como referência, sem manutenção prometida. Consulte as [conclusões](encerramento.md).

O Canivete prepara o laboratório de QA. O aluno escreve seus testes, cenários e assertions. Requer Windows PowerShell 5.1; não instala dependências para executar o próprio utilitário.

## Iniciar

Na raiz do repositório:

```powershell
.\scripts\canivete.ps1
```

O menu oferece diagnóstico, preparação e criação de projeto. A primeira passagem é sempre simulação. Solicitar aplicação ainda exige as confirmações individuais dos scripts. Também é possível usar os comandos abaixo diretamente.

Em Preparar ambiente, deixe Perfil vazio para selecionar nomes separados por vírgula. O menu exibe os nomes do catálogo; `T` seleciona todos e Enter ou `Q` cancela. A seleção e o modo são reutilizados ao solicitar aplicação, sem uma segunda escolha de ferramentas. A seleção por números continua disponível no instalador chamado diretamente. Consulte também o [roteiro após formatação](pos-formatacao.md).

## Diagnosticar

```powershell
.\scripts\verificar.ps1
.\scripts\verificar.ps1 -Versoes
.\scripts\verificar.ps1 -Projeto 'C:\Dev\meu-projeto' -Versoes
```

Sem `-Versoes`, o diagnóstico localiza comandos sem executá-los. A opção consulta versões de executáveis conhecidos (incluindo Java, javac, Maven, Git, Node e npm.cmd), sem executar testes ou instalar dependências. Uma resposta de versão não valida todas as funções de um programa. Registro, PATH, serviço e dependência declarada são evidências diferentes. “Não localizado” significa somente que a fonte consultada não encontrou o item. “Erro na consulta” ou versão inconclusiva exige revisão.

## Selecionar e simular

```powershell
.\scripts\instalar.ps1 -Fila -Ferramentas 'Git'
.\scripts\instalar.ps1 -Fila -Ferramentas 'Git','VS Code'
.\scripts\instalar.ps1 -Fila -Perfil essencial
.\scripts\instalar.ps1 -Fila -Perfil apis-bancos
.\scripts\instalar.ps1 -Fila -Perfil avancado
.\scripts\instalar.ps1 -Fila -Todas
```

Perfis são independentes e vêm de `config/ferramentas.json`. Não combine Perfil, Ferramentas e Todas. Com `powershell.exe -File`, use uma única string CSV, por exemplo `-Ferramentas "Git,VS Code"`. Sem seleção, são oferecidos números de ferramentas. Dependências npm/Maven e módulos continuam em seu próprio contexto; servidores, Maven, Mockoon e outros itens sem método de aplicação revisado exigem revisão. Docker está adiado.

`INSTALAR` é uma proposta baseada no escopo consultado. `ATUALIZAR` é somente recomendação, não autorização nem garantia de compatibilidade. `MANTER` preserva uma instalação reconhecida. `REVISAR` bloqueia decisão automática. Atualizações reais e configuração/inicialização de serviços não são implementadas.

## Solicitar aplicação real futuramente

**Os exemplos abaixo alteram o computador somente depois de confirmação no terminal. Não fazem parte do desenvolvimento ou dos testes automatizados.**

```powershell
.\scripts\instalar.ps1 -Fila -Ferramentas 'Git','VS Code' -Modo AUTOMATICO -Aplicar
.\scripts\instalar.ps1 -Fila -Ferramentas 'Postman' -Modo INTERATIVO -Aplicar
```

`AUTOMATICO` delega os parâmetros silenciosos ao WinGet e ao manifesto do pacote; não improvisa switches de instaladores. `INTERATIVO` permite o assistente do pacote. Nenhum modo contorna UAC. A fila não aceita contratos da fonte automaticamente. Fonte inacessível ou sem acordos previamente resolvidos resulta em revisão, sem aceite implícito.

Antes de cada instalação, o script apresenta metadados, URLs/termos fornecidos pelo WinGet, versão exata e comando. Leia os termos antes de digitar `INSTALAR E ACEITAR TERMOS <ID> <versao> <MODO>`. Essa autorização inclui o aceite dos contratos do pacote mostrado. Outra resposta cancela a fila. Se as informações não forem suficientes para avaliar os termos, cancele. O comando fixa ID, fonte e versão; não permite upgrade, dependências adicionais nem reinício automático. Mudança de estado ou dos metadados depois da confirmação bloqueia a aplicação.

Sem `-Fila`, os comandos antigos mantêm o fluxo legado restrito ao Node.js LTS e não aceitam `-Modo`.

## Acompanhar, falhar e retomar

A fila apresenta o plano completo antes de iniciar e executa uma ferramenta por vez. O relatório final no terminal lista todas as selecionadas, inclusive as não executadas.

| Resultado | Próximo passo |
| --- | --- |
| SIMULACAO | Nenhuma instalação foi solicitada. |
| JA_VERIFICADO | Instalação reconsultada e verificação aprovada; preservada mesmo com atualização disponível. |
| VERIFICADO | Instalador retornou zero e verificação posterior passou. |
| CANCELADO | Confirmação recusada; itens seguintes não executados. |
| REVISAR / INTERROMPIDO | Resolver consulta, compatibilidade ou mudança de ambiente antes de repetir. |
| FALHA | Inspecionar a saída do WinGet; pode haver alterações parciais. Não há limpeza ou repetição automática. |
| REINICIO_NECESSARIO | Fila interrompida. Avaliar reinício manual em momento adequado. |
| VERIFICACAO_PENDENTE | Instalação não foi comprovada como funcional. GUI exige validação manual separada; inventário não basta. |
| NAO_EXECUTADO | O item não foi iniciado após interrupção anterior. |

Para retomar, repita a seleção, inicialmente sem `-Aplicar`. Não há arquivo de sucesso usado como autorização: inventário e verificações são feitos novamente. Itens já verificados não são reinstalados. Um aplicativo gráfico sem verificação funcional automática pode continuar bloqueando a seleção: inspecione-o manualmente e prepare os demais com uma seleção explícita separada. Não altere bancos sem avaliar dados e backups.

Saídas: `0` simulação, sucesso ou cancelamento explícito; `1` falha do instalador; `2` revisão/verificação/reinício pendente. O relatório é no terminal; a fila não promete persistência de histórico de instalações.

## Criar projeto

```powershell
# Só a pasta final (simulação):
.\scripts\criar-projeto.ps1 -Tipo pasta -Nome estudo -Destino 'C:\Dev\estudo'
# Estrutura comentada, sem solicitar npm:
.\scripts\criar-projeto.ps1 -Tipo playwright-typescript -Nome estudo -Destino 'C:\Dev\estudo' -SomenteEstrutura
```

Acrescente `-Aplicar` apenas quando decidir criar. A pasta tem confirmação própria; a estrutura exige confirmação geral e, para cada arquivo diferente, diff e autorização individual. Sem `-SomenteEstrutura`, npm continua sendo etapa opcional com confirmação separada. Destino é a pasta final; Nome nunca é acrescentado ao caminho. Não inicializa Git nem gera testes prontos. Manifestos, lockfile e dependências existentes são preservados até autorização específica.

O resultado da estrutura lista criados, preservados por recusa, mantidos iguais, substituídos, falhos e não executados. Simulação não conta propostas como criações. Falha interrompe a escrita e mantém a contagem do que já aconteceu, sem rollback. Em `package.json`, o diff semântico destaca propriedades e depois mostra o texto final completo antes da decisão.

## Limites da entrega

As aplicações reais da fila, UI, contratos, UAC, download, reinício e compatibilidade dos pacotes não foram validados neste desenvolvimento. Os testes são MOCKADO. GUI, serviços e métodos manuais podem exigir acompanhamento; o Canivete não certifica o computador como totalmente preparado. O catálogo mantém 25 entradas e não garante as versões mais recentes.

Referências técnicas: [opções oficiais do WinGet install](https://learn.microsoft.com/en-us/windows/package-manager/winget/install), [tipos de instalador e modos suportados](https://github.com/microsoft/winget-pkgs/blob/master/doc/manifest/schema/1.10.0/installer.md), [códigos de retorno](https://github.com/microsoft/winget-cli/blob/master/doc/windows/package-manager/winget/returnCodes.md). Os métodos dependem da versão do WinGet e dos manifestos disponíveis; ausência de suporte resulta em interrupção segura.
