# Histórico de execuções

## Correção objetiva do criador Playwright/TypeScript — 01/12/2026

Partida: `main`, árvore limpa, HEAD observado `25244d2`, três commits locais à frente da referência local origin/main. Escopo autorizado: corrigir o gerador, adicionar regressões e criar um commit local, sem push, instalação ou modificação do projeto existente. DEF-012/013 foram registrados inicialmente como relatos com causas não confirmadas no VS Code.

Inspeção confirmou o modelo `commonjs/node` e que a detecção já distinguia declaração e pacote local, mas mostrava apenas `instalada: False`, sem orientação explícita. Mantida a estratégia de preservar manifesto/lockfile/configurações e nunca instalar npm sem consentimento. O novo modelo usa Node16/Node16 (TypeScript >= 4.7); o plano recomenda versões revisadas das dependências locais ausentes, inclusive `@types/node`. Não se remove `types: [node]` nem se oculta depreciação. Não houve mudança no fluxo de autorizações.

| Execução / resumo derivado | Início São Paulo em 01/12/2026 | Classificação / resultado |
| --- | --- | --- |
| [20261201-175257209-ab951ad6](../evidencias/resumos/20261201-175257209-ab951ad6.json) | 17:52:57.209 −03:00 | MOCKADO, **103 casos, 101 aprovados, 2 falhos** antes da correção: PRJ-031 encontrou o par antigo, PRJ-032 não encontrou recomendação explícita |
| [20261201-175923971-06a09296](../evidencias/resumos/20261201-175923971-06a09296.json) | 17:59:23.971 −03:00 | MOCKADO, **103/103 aprovados**, zero falhos, pendentes ou ignorados após a correção |

Runner seguro em processo filho com política temporária, Pester local 3.4 / Windows PowerShell 5.1. São 43 QA, 34 PRJ e 26 FILA. PRJ-031 a 034 cobrem par de módulos/tipagem, dependências declaradas mas não instaladas, pacotes presentes e recusa de arquivos existentes com hashes preservados em fixtures. As barreiras de IO/npm continuam ativas; XML/JSON e hashes das fontes finais conferidos. Originais preservados e ignorados; cópias derivadas sanitizadas com **commit de origem null**, pois as fontes testadas eram da cópia de trabalho antes do commit local.

### Leitura do projeto e mudanças externas

O [registro separado](../evidencias/resumos/20261201-prj-tipagem-leitura.json), REAL_CONTROLADO somente de leitura, distingue os momentos: na primeira consulta foram observados Playwright 1.65.1, manifesto CommonJS sem TypeScript/@types/node declarados, ausência de seus manifestos locais e tsconfig commonjs/node. Posteriormente, @types/node estava declarado e localizado como 26.6.11, e o tsconfig passou a NodeNext. A autoria e os momentos dessas mudanças externas não foram determinados; esta tarefa não escreveu no projeto nem executou npm. Nada foi revertido.

O original intermediário reuniu notas da leitura inicial com hashes coletados depois; a cópia derivada ressalva essa diferença temporal, separa as observações de sessão dos snapshots e inclui hashes dos dois originais intactos. Não afirmar imutabilidade global do projeto nem usar suas mudanças como aprovação do gerador. O tsconfig mudou entre os snapshots; os demais cinco caminhos mantiveram presença/hash nessa comparação específica.

A versão efetiva de TypeScript no VS Code continua não confirmada; o compilador local não foi localizado nas consultas. A compatibilidade da escolha Node16 é fundamentada na documentação oficial e nas regressões do modelo, não em execução de tsc/Playwright. **Compilação, execução de testes do aluno e confirmação dos avisos no editor: NAO_EXECUTADO.** Nenhum programa foi instalado, nenhum serviço ou configuração persistente foi alterado e não houve push.

## Revisão e validação para commits locais — 01/12/2026

Revisados os 27 arquivos pendentes do desenvolvimento de 18/11, partindo de `main` no commit `7ed439376796415fca5aca4f56e5e6162042501b`, com índice vazio. As 13 fontes registradas na execução final anterior conservaram seus SHA256; não houve alteração de produção ou testes nesta revisão. Foram conferidos diffs de produção, catálogo, testes, documentação e sete resumos derivados históricos, incluindo os hashes dos originais locais. Nenhuma alteração pendente foi descartada ou revertida.

Executado somente o runner seguro em processo filho: `powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\testar.ps1`, sem alteração persistente de política. Execução [20261201-170922310-f390a44d](../evidencias/resumos/20261201-170922310-f390a44d.json), início **01/12/2026 17:09:22.310 −03:00**, classificação **MOCKADO**, resultado **99/99 aprovados**, zero falhos, pendentes ou ignorados. Produção preservada durante a execução; XML/JSON concordam em contagens e hash do XML. As fontes atuais conferem com o relatório. O aviso de falha de IO fictícia de PRJ-017 é esperado.

Os originais XML/JSON permanecem intactos em pasta ignorada. A cópia derivada registra sanitização e hashes dos originais. **Commit de origem null**: a suíte testou fontes da cópia de trabalho antes dos commits locais; o HEAD observado não foi atribuído como origem da execução. A autorização atual permite commits locais organizados, sem push; a divisão revisada está em [versionamento de QA](versionamento-qa.md).

Não foram executados instaladores, npm, atualizações, consultas WinGet reais, alterações de serviços ou comandos em projetos de alunos. Nenhuma consulta remota Git foi necessária nesta revisão; o estado atual do servidor não foi reconfirmado. As limitações de UI, contratos, UAC, reinício e instalações reais continuam as descritas abaixo.

## Desenvolvimento de preparação sequencial — 18/11/2026

Auditoria inicial: main limpa no commit `7ed439376796415fca5aca4f56e5e6162042501b`, igual à referência local origin/main. Duas consultas `git ls-remote origin refs/heads/main` nesta sessão falharam por conexão HTTPS indisponível. Não houve fetch, commit, push, instalação ou alteração persistente do Windows. A igualdade com a referência local não confirma o servidor atual.

Arquitetura preservada: catálogo JSON e funções do instalador original, diagnóstico separado, QaProjeto e worker isolado. Acrescentados módulo de funções `fila.ps1` carregado por `-Fila`, menu `canivete.ps1`, diagnóstico opcional de versões/objetos, modo pasta/somente estrutura, MEL-001 e MEL-002. Servidores, métodos manuais e atualizações reais não são aplicados. GUI sem verificação funcional interrompe com pendência; versões de CLI não certificam todos os recursos.

Todas as execuções da tabela são **MOCKADO** em PowerShell 5.1 / Pester 3.4 local. XML e JSON originais permanecem ignorados, sem edição; cópias derivadas revisadas registram hashes e proveniência. Nenhuma execução é atribuída ao commit auditado: fontes da cópia de trabalho, **commit de origem null**, identificadas por SHA256.

| Execução / resumo derivado | Início São Paulo, 18/11/2026 | Resultado | Observação |
| --- | --- | --- | --- |
| [20261118-173902141-180c8702](../evidencias/resumos/20261118-173902141-180c8702.json) | 17:39:02 −03:00 | 90 casos, 85 aprovados, 5 falhos | DEF-011: assertions Pester 3 e módulos homônimos nos testes novos |
| [20261118-174026646-87bc1623](../evidencias/resumos/20261118-174026646-87bc1623.json) | 17:40:26 −03:00 | 91/91 aprovados | Correção do harness e caso pasta/somente estrutura |
| [20261118-174317425-87e4195f](../evidencias/resumos/20261118-174317425-87e4195f.json) | 17:43:17 −03:00 | 97/97 aprovados | Integração da fila em worker e diagnóstico opcional |
| [20261118-174514026-83c1effb](../evidencias/resumos/20261118-174514026-83c1effb.json) | 17:45:14 −03:00 | 98/98 aprovados | Regressão de LASTEXITCODE ao voltar ao menu |
| [20261118-174650375-fd85e6d0](../evidencias/resumos/20261118-174650375-fd85e6d0.json) | 17:46:50 −03:00 | 98/98 aprovados | Mensagens/ajuda e técnica do worker revisadas |
| [20261118-174802926-781dd9f5](../evidencias/resumos/20261118-174802926-781dd9f5.json) | 17:48:02 −03:00 | **99/99 aprovados**, zero falhos, pendentes ou ignorados | Fontes finais; parser de metadados em inglês/português compatível com PS 5.1 |

A última execução contém **43 QA + 30 PRJ + 26 FILA**. Produção preservada durante os testes; hashes das fontes finais conferidos contra o resumo. XML/JSON concordam em contagens e resultado. MEL-001: PRJ-017/025/026/027; MEL-002: PRJ-015/016/028/029. Os códigos de instalação, versões, metadados e confirmações da fila são falsos nos testes; não comprovam operações reais. O aviso de IO fictícia é esperado em PRJ-017.

### Diagnóstico real limitado a leitura

Registro [20261118-diagnostico-leitura](../evidencias/resumos/20261118-diagnostico-leitura.json), **REAL_CONTROLADO / COMPROVADO POR ARTEFATO**, separado da suíte. Executado `verificar.ps1 -Versoes -PassThru` em processo filho com política temporária de processo, sem alteração persistente. A primeira chamada direta foi bloqueada pela política; essa falha é observação da sessão, não diagnóstico aprovado nem relatório reconstruído.

Git respondeu `2.56.0.windows.4`, VS Code `1.146.0`, Node `v26.13.1` e npm `11.20.0`. WinGet e Python foram somente localizados, sem versão/funcionalidade confirmada. Java, javac, Maven, TypeScript CLI, k6, Docker CLI, mysql e mongosh não foram localizados no PATH. Os aplicativos pesquisados (IntelliJ, Postman, Insomnia, Mockoon, componentes MySQL/MongoDB, Docker Desktop, JMeter e GitHub Desktop) não tiveram correspondência no Registro; nenhum serviço de banco correspondeu aos padrões. Isso não comprova ausência global. GitHub CLI, SQLite, DBeaver, Allure e módulo Pester não são inventariados por esse diagnóstico; não inferir seus estados. O uso de Pester local pelo runner comprova sua disponibilidade apenas para o QA desta sessão.

Nenhum projeto do aluno foi consultado ou alterado. Playwright/Chromium permanecem referências históricas não reconfirmadas nesta leitura. O JSON original contém dados locais e permanece ignorado; a cópia derivada remove caminhos/fontes/observações e registra SHA256 do original e do script. Não houve instalação, atualização, início/configuração de serviços ou mudança de dados. O NETO-LAB não está declarado completamente preparado.

### Validações reais pendentes

Fila AUTOMATICO/INTERATIVO com pacotes reais, contratos/fontes, UAC, falhas de rede/permissão, reinício físico, GUI e compatibilidade de projetos: **NAO_EXECUTADO** nesta entrega. Bancos exigem avaliação de dados/backups e autorização específica, sem alteração automática. Maven/Mockoon e métodos manuais exigem planejamento próprio. A aplicação npm e os testes dos alunos não foram executados. O [guia do usuário](guia-usuario.md) documenta comandos, relatório no terminal e retomada por reconsulta.

Datas desta entrega em America/Sao_Paulo (UTC−03:00). Ambiente informado pelo usuário: Windows 11 Pro e VS Code. Ambiente medido pelo runner: Windows PowerShell **5.1.26100.9818**, Pester **3.4.0**, processo **64 bits**, versão Windows retornada pelo runtime **10.0.26300.0**. O identificador do runtime não é uma nova confirmação da edição comercial do Windows.

## Antes da documentação versionada

Não existem relatórios brutos preservados dessas etapas no repositório. Os IDs QA foram atribuídos agora e servem como rastreabilidade retrospectiva, não como prova de execução histórica.

| Registro | Data | Origem e cenário | Resultado e classificação | Evidência disponível |
| --- | --- | --- | --- | --- |
| HIST-001 | 2026-11-17, horário não arquivado | Usuário informou que `-File -Ferramentas "Git","VS Code"` chegava como um nome CSV | RELATADO; originou DEF-001 | Conversa; nenhum artefato bruto |
| HIST-002 | 2026-11-17, horário não arquivado | Ferramentas da sessão validaram CSV, arrays, perfis, seleção interativa e códigos de erro | OBSERVADO NA SESSÃO; regressões atuais QA-009/039/040/041 | Saídas na conversa; sem relatório arquivado |
| HIST-003 | 2026-11-17, horário não arquivado | Usuário informou `winget --version` = v1.29.380 no terminal do VS Code | RELATADO | Mensagem do usuário |
| HIST-004 | 2026-11-17, horário não arquivado | Consultas da sessão: PATH continha WindowsApps; Get-Command encontrava WinGet; execução falhava na sandbox e retornava v1.29.380 fora dela, após autorização | OBSERVADO NA SESSÃO; restrição de contexto, sem alteração de PATH ou permissões | Saídas na conversa; não reexecutadas pela suíte |
| HIST-005 | 2026-11-17, horário não arquivado | Consultas autorizadas list/upgrade: Git 2.56.0.4 e VS Code 1.146.0; sem upgrade listado para esses IDs na fonte consultada | OBSERVADO NA SESSÃO, não prova de estado atual | Saídas na conversa; sem arquivo de inventário arquivado |
| HIST-006 | 2026-11-17, horário não arquivado | Primeira aplicação Node implementada e exercitada com funções falsas em memória | OBSERVADO NA SESSÃO; sem instalação real; nenhuma contagem agregada reconstruída | Saídas na conversa; agora coberto por QA-025 a QA-035/042/043 |

## Execuções desta entrega

**Tipo global das execuções automatizadas abaixo: `MOCKADO`**, inclusive as tentativas reprovada/incompleta. Há mocks nas operações externas, verificações estáticas e leitura controlada de arquivos reais. A classificação não é o resultado: as falhas originais permanecem falhas. Para registros antigos, o rótulo é retrospectivo nos resumos derivados; não consta necessariamente dos originais. Técnicas individuais estão no plano e nos novos `casos[].tecnicas`, sem transformar a execução em validação real de instalação.

| Execução | Início São Paulo | Ambiente | Resultado real | Evidência |
| --- | --- | --- | --- | --- |
| `20261117-154802196-29e46476` | 2026-11-17 15:48:02.196 −03:00 | PowerShell 5.1 / Pester 3.4 / sandbox | ERRO DE INFRAESTRUTURA: exportador XML nativo recebeu acesso negado ao consultar CIM/WMI. Contagem de testes não recuperada nessa tentativa; não é aprovação. DEF-006 | XML local parcial em `evidencias/execucoes/<id>/pester.nunit.xml`, ignorado; erro observado na sessão |
| `20261117-154901824-e02807e8` | 2026-11-17 15:49:01.824 −03:00 | 5.1.26100.9818 / 3.4.0 / 64 bits / sandbox | COMPROVADO POR ARTEFATO: 43 casos, 36 aprovados, **7 falhos**, zero pendentes/ignorados. Produção preservada. Falhas no harness, DEF-007 | [Resumo revisado reprovado](../evidencias/resumos/20261117-154901824-e02807e8.json); XML bruto local ignorado |
| `20261117-154951182-4a307157` | 2026-11-17 15:49:51.182 −03:00 | 5.1.26100.9818 / 3.4.0 / 64 bits / sandbox | COMPROVADO POR ARTEFATO: **43/43 aprovados**, zero falhos/pendentes/ignorados. Produção preservada. Exportação sem WMI e regressão do harness confirmadas | [Resumo revisado aprovado](../evidencias/resumos/20261117-154951182-4a307157.json); XML bruto local ignorado |
| `20261117-155843943-58008942` | 2026-11-17 15:58:43.943 −03:00 | 5.1.26100.9818 / 3.4.0 / 64 bits; Windows runtime 10.0.26300.0 | COMPROVADO POR ARTEFATO: **43/43 testes isolados aprovados**, zero falhos/pendentes/ignorados. Interações externas substituídas por mocks; sem instalação real. XML/JSON e hashes das sete fontes conferidos nesta revisão | [Resumo derivado revisado](../evidencias/resumos/20261117-155843943-58008942.json); XML/JSON originais preservados e ignorados |
| `20261117-161114058-8591ed63` | 2026-11-17 16:11:14.058 −03:00 | 5.1.26100.9818 / 3.4.0 / 64 bits; Windows runtime 10.0.26300.0 | **MOCKADO**, COMPROVADO POR ARTEFATO: **43/43 aprovados**, zero falhos/pendentes/ignorados. Inclui verificações estáticas, leitura controlada e mocks; metadados nativos no novo JSON/XML. Produção preservada | [Resumo derivado revisado](../evidencias/resumos/20261117-161114058-8591ed63.json); novos XML/JSON originais locais; commit de origem não comprovado |

Na execução intermediária, falharam QA-022 e QA-027 a QA-032. O histórico de mocks estava acumulado no escopo Describe, e um helper não era visível dentro do módulo instrumentado. A correção limitou as contagens a `It` e carregou o helper no módulo de teste. Não houve correção de produção nessa etapa.

Cada resumo contém hashes das fontes e do XML local. Uma edição futura invalida a associação do resultado antigo com a nova fonte: crie nova execução e nova linha. Falhas anteriores não devem ser apagadas nem convertidas em aprovações.

### Proveniência da execução 15:58

O relatório original não contém commit. A revisão encontrou QA ainda não rastreado e mudanças anteriores em `scripts/instalar.ps1`; portanto **commit de origem não comprovado (`null`)**. Os sete SHA256 registrados coincidem com a cópia de trabalho revisada. Não é correto atribuir esse resultado ao HEAD nem afirmar que uma publicação apenas dos arquivos de QA validaria o instalador antigo daquele commit.

O runner não foi reexecutado nesta preparação: XML/JSON consistentes, 43 casos coincidentes e fontes testadas inalteradas. Foram alterados somente textos de documentação/proveniência, sem mudar testes ou comportamento de produção. Os originais não foram sanitizados em seu lugar: a cópia derivada acrescenta hashes dos artefatos e o limite de proveniência.

Essa afirmação descreve a preparação anterior. Na padronização posterior, o gerador e o teste QA-001 foram alterados; a nova execução segura `20261117-161114058-8591ed63` foi concluída como `MOCKADO`, 43/43. Não associar os hashes antigos a essas novas fontes. Os resumos derivados antigos explicitam a atribuição retrospectiva de tipo/técnicas e a divergência atual dos hashes do gerador/teste; seus resultados e originais foram preservados.

## Instalação direta relatada — REAL_CONTROLADO

Registro **REAL-20261117-NODE-WINGET-DIRETO**, data informada **17/11/2026**, horário não fornecido. Tipo de execução: **REAL_CONTROLADO**; grau de comprovação: **RELATADO pelo usuário**, sem log bruto, captura ou transcrição anexados e sem reprodução independente nesta entrega. Ambiente informado anteriormente: Windows 11 Pro, VS Code e Windows PowerShell 5.1; não aferido novamente.

O usuário informou ter executado diretamente:

```powershell
winget install --id OpenJS.NodeJS.LTS --exact --source winget --interactive --no-upgrade --skip-dependencies
```

| Etapa | Resultado informado |
| --- | --- |
| Instalação direta | WinGet exibiu `Successfully installed` |
| Inventário | Node.js LTS `26.13.1` |
| PATH inicial da sessão | `node` e `npm.cmd` não eram encontrados |
| Verificação pelos caminhos completos | Node `v26.13.1` e npm `11.20.0` funcionaram |
| Ajuste | Somente o PATH da sessão foi atualizado, conforme relato; comando exato não fornecido |
| Verificação após ajuste | `node --version` e `npm.cmd --version` funcionaram, com as versões informadas acima |
| Resolução | `Get-Command node` apontou `C:\Program Files\nodejs\node.exe` |

Resultado documental: **SUCESSO_RELATADO da instalação via WinGet direto**. Não há código de saída numérico, horário, hash de instalador ou commit de origem comprovado. O PATH inicial desatualizado não equivale, neste relato, a falha de instalação: os caminhos completos funcionavam antes do ajuste da sessão. Não inferir persistência do PATH nem sucesso em novo terminal.

Evidência derivada: [registro sanitizado do relato](../evidencias/resumos/20261117-node-lts-winget-direto-relato.json). Não foi fabricado relatório Pester/XML nem saída de terminal. Nenhum comando de instalação, versão ou alteração de PATH foi executado pelo assistente nesta entrega.

**A rotina `scripts/instalar.ps1 -Aplicar` não foi usada nesse procedimento e continua sem validação real ponta a ponta.** Seus 43 testes automatizados permanecem `MOCKADO`, com os mesmos artefatos e resultados anteriores.

## Estrutura Básica Comentada — execuções observadas

As execuções abaixo acrescentam 20 casos PRJ aos 43 originais. São **MOCKADO**, com criação e npm falsos; fixtures são gravadas apenas no TestDrive temporário. Nenhum script foi chamado com `-Aplicar` e nenhuma dependência foi instalada.

| Execução | Data/hora São Paulo | Resultado comprovado por artefato | Evidência |
| --- | --- | --- | --- |
| `20261117-170822514-f6d9c32b` | 17/11/2026 17:08:22.514 −03:00 | 63 casos, 54 aprovados e 9 falhos. Os 43 originais passaram; um defeito de nome em maiúsculas e oito problemas de isolamento dos mocks PRJ | [Resumo reprovado](../evidencias/resumos/20261117-170822514-f6d9c32b.json) |
| `20261117-170957796-626fc625` | 17/11/2026 17:09:57.796 −03:00 | 63 casos, 58 aprovados e 5 falhos. Restavam problemas no encaminhamento de mocks de Test-Path (PathType nulo) | [Resumo reprovado](../evidencias/resumos/20261117-170957796-626fc625.json) |
| `20261117-171159317-0cdeda5b` | 17/11/2026, horário identificado no diretório local | Execução interrompida durante diagnóstico de lentidão, sem relatório final utilizável. Não há aprovação nem contagem final reconstruída | Diretório local de execução sem resumo/XML; interrupção observada na sessão |
| `20261117-171430336-2439193e` | 17/11/2026 17:14:30.336 −03:00 | **63/63 aprovados**, zero falhos, pendentes ou ignorados. PowerShell 5.1.26100.9818, Pester 3.4.0, 64 bits. Arquivos protegidos preservados | [Resumo aprovado](../evidencias/resumos/20261117-171430336-2439193e.json) |

Correções: comparação de nome passou a ser sensível a maiúsculas; o cenário sintético de junction passou a usar módulo próprio, sem contaminar leitores dos outros casos. As confirmações falsas foram reinicializadas por etapa. Registros DEF-008 e DEF-009. Um diagnóstico auxiliar da suíte PRJ foi interrompido sem relatório agregado; não foi contado como aprovação. XML/JSON originais locais foram preservados; cópias revisadas não contêm caminhos pessoais. As fontes novas não estavam commitadas: commit de origem não comprovado (`null`).

### Projeto existente: simulação somente leitura

Registro **OBS-PLAYWRIGHT-EXISTENTE-20261117**, tipo `REAL_CONTROLADO` limitado a **leitura e simulação**, não instalação. Foi executado o script sem `-Aplicar`, com `-Tipo playwright-typescript -Nome qa-playwright -Destino C:\Dev`, saída **0 / SIMULACAO**. O planejamento exibiu revisão de `package.json` e criação de seis arquivos básicos; nenhuma ação foi aplicada.

Leitura confirmou Playwright `1.65.1`, declarado como `^1.65.1`, manifesto, lockfile e node_modules existentes; TypeScript e `@types/node` não foram localizados como pacotes locais. Node `26.13.1` e npm foram localizados no caminho padrão. Diretórios `chromium-1255` e `chromium_headless_shell-1255` foram observados no cache, sem executar navegadores ou confirmar compatibilidade.

Antes/depois, **196 arquivos** do projeto produziram o mesmo SHA256 agregado `A4B18719B030F9CE1077E9932EAA56E585D22161E0840EC089337F72333603D6`. O agregado usa caminhos relativos ordenados e o hash de cada arquivo. A [evidência revisada](../evidencias/resumos/20261117-playwright-simulacao-existente.json) inclui hash da transcrição local ignorada pelo Git e do script usado. Não é validação do caminho real de escrita/npm.

## Correção de Destino final — DEF-010

O usuário relatou que `-Nome qa-playwright -Destino "C:\Dev\qa-playwright"` resultava na raiz duplicada `C:\Dev\qa-playwright\qa-playwright`. A inspeção confirmou a composição anterior entre pasta-base e Nome. A correção torna Destino a pasta final, sem concatenação, e aceita caminhos relativos normalizados pela localização PowerShell. Os exemplos anteriores com pasta-base descrevem o contrato antigo; seus artefatos não foram reescritos.

Execução **`20261117-172726440-979f713b`**, início **17/11/2026 17:27:26.440 −03:00**, tipo **MOCKADO**: **67/67 aprovados**, zero falhos, pendentes ou ignorados; PowerShell 5.1.26100.9818, Pester 3.4.0, 64 bits. Inclui 43 casos originais e 24 PRJ, sendo quatro regressões novas de raiz final, projeto novo e validação/normalização. [Resumo revisado](../evidencias/resumos/20261117-172726440-979f713b.json). As fontes eram da cópia de trabalho, sem commit de origem comprovado.

Registro de simulação **OBS-PLAYWRIGHT-DESTINO-FINAL-20261117**, tipo `REAL_CONTROLADO` limitado a leitura/simulação. Executado sem `-Aplicar`, com `-Tipo playwright-typescript -Nome qa-playwright -Destino "C:\Dev\qa-playwright"`; saída **0 / SIMULACAO**. A raiz exibida foi exatamente `C:\Dev\qa-playwright`. `package.json`, `package-lock.json` e `node_modules` foram reconhecidos nessa raiz, e Playwright foi detectado como `1.65.1`, declarado `^1.65.1`, sem reinstalação.

O plano manteve somente propostas: revisar o manifesto e criar os seis arquivos ausentes. Os **196 arquivos** conservaram o SHA256 agregado `A4B18719B030F9CE1077E9932EAA56E585D22161E0840EC089337F72333603D6` antes/depois. Nenhum arquivo ou diretório foi aplicado pelo recurso. [Evidência sanitizada](../evidencias/resumos/20261117-playwright-destino-final-simulacao.json); transcrição original local ignorada pelo Git. Instalar/verificar e catálogo foram preservados. Não houve instalação, commit ou push.

## Aplicação parcial de criar-projeto relatada — REAL_CONTROLADO

Registro **REAL-20261117-CRIAR-PROJETO-APLICAR**, data informada **17/11/2026**, horário não fornecido. Tipo **REAL_CONTROLADO**, grau de comprovação **RELATADO pelo usuário**, sem log, captura ou transcrição anexados. O assistente não reproduziu a aplicação nem consultou/modificou o projeto do aluno nesta etapa documental.

Comando informado:

```powershell
.\scripts\criar-projeto.ps1 -Tipo playwright-typescript -Nome qa-playwright -Destino "C:\Dev\qa-playwright" -Aplicar
```

| Etapa | Informação recebida |
| --- | --- |
| Autorização de estrutura | Usuário digitou `CRIAR ESTRUTURA qa-playwright` |
| Substituição do manifesto | Usuário respondeu `NAO`, recusando substituir `package.json` |
| Resultado | `ARQUIVOS_PRESERVADOS; DEPENDENCIAS_NAO_EXECUTADAS` |
| Verificação posterior | Usuário informou `Test-Path` confirmando os seis arquivos abaixo |

Presenças relatadas: `README.md`, `tests/README.md`, `docs/README.md`, `playwright.config.ts`, `tsconfig.json` e `.gitignore`. São **seis confirmações de presença**, não uma contagem de criações emitida pelo script nem uma verificação independente de conteúdo. A preservação de `package.json` é relatada pela recusa e pelo resultado; não foi fornecida comparação byte a byte.

O procedimento cobre **aplicação parcial de estrutura com preservação do manifesto**. Não cobre substituição autorizada, instalação npm, browsers ou execução de testes do aluno. O resultado indica que npm não foi executado; não presumir que houve uma terceira pergunta de autorização. Nenhum código de saída numérico foi fornecido, mesmo que a análise do código preveja um retorno para esse ramo. Horário, commit, hash do script efetivamente executado e hashes anteriores do projeto permanecem não comprovados. Não reaproveitar hashes das simulações anteriores como baseline dessa aplicação.

[Resumo sanitizado do relato](../evidencias/resumos/20261117-criar-projeto-aplicacao-relato.json). As melhorias **MEL-001** (contagens por ação) e **MEL-002** (diff legível do manifesto) foram registradas como pendentes, não implementadas. Os 43 casos originais e os 24 PRJ continuam `MOCKADO`, com seus resultados históricos preservados; a suíte não foi reexecutada para esta mudança exclusivamente documental.

## Não executado pela suíte / não validado em execução real independente

Instalação real pelo `-Aplicar` de `instalar.ps1`; instalação de dependências pelo npm de `criar-projeto.ps1`; substituição autorizada de manifesto; upgrades e remoções reais; tratamento de EULA/UAC/reboot; testes em Pester 4/5 e outros ambientes. Os cenários automatizados de `-Aplicar` usam somente mocks isolados. O relato novo cobre criação parcial de estrutura e recusa do manifesto, não as demais etapas.

Esses cenários têm tipo `NAO_EXECUTADO` em execução real pela suíte. Os registros externos `REAL_CONTROLADO` com grau `RELATADO` não são reprodução independente nem mudam a classificação dos testes automatizados.

## Modelo para nova execução

`ID | data com fuso | ambiente medido | casos executados/contagens | resultado | hashes e link para resumo revisado | defeitos/limitações`

Se a execução não chegar ao relatório, registrar o erro e o que efetivamente foi observado; não inventar contagens. Revisar os dados antes de publicar evidências. Nenhum commit/push é automático.
