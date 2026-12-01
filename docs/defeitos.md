# Registro de defeitos e limitações

Um relato é separado de reprodução. “Corrigido” exige regressão identificada; instalação real não foi testada. Impacto aqui descreve o desenvolvimento/QA, sem substituir análise de segurança.

| ID | Origem / reprodução | Esperado versus observado | Impacto | Estado / regressão |
| --- | --- | --- | --- | --- |
| DEF-001 | Relato do usuário na sessão anterior, sem log preservado | Com `powershell.exe -File`, `Git,VS Code` deveria selecionar dois itens; chegava como um nome único | Seleção múltipla bloqueada | Correção prévia observada na sessão; normalização CSV comprovada agora por QA-009/039. O worker não reproduz o transporte nativo exato de `-File instalar.ps1`; esse ponto continua como observação anterior |
| DEF-002 | Observado na sessão: WinGet resolvido, mas inacessível na sandbox; funcionava fora após autorização pontual | Descoberta de comando não garante que o launcher possa ser executado | Consultas tornam-se inconclusivas | Limitação de ambiente, sem mudar PATH/ACL; comportamento inconclusivo coberto com mocks em QA-019. Nenhum novo teste real WinGet nesta entrega |
| DEF-003 | Ajuda real v1.29.380 lida na sessão anterior | Versão antiga do script exigia `--disable-source-update`, opção ausente | Omitia consulta WinGet mesmo quando executável funcionava fora da sandbox | Código corrigido previamente; QA-004 verifica ausência da flag. Sem alegar que a consulta seja livre de logs/cache internos |
| DEF-004 | Documentação da Microsoft e ajuda lidas na sessão anterior | `winget upgrade --id` não é prévia, pode atualizar; deve usar listagem sem seleção e filtrar ID em memória | Implementação insegura se confundida com leitura | Comando perigoso não foi executado; implementação atual protegida por QA-004. Registro de decisão preventiva, não incidente de atualização |
| DEF-005 | README lido nesta entrega dizia “instalador ainda não implementado” | Documentação deveria reconhecer simulação e aplicação restrita Node | Desorientação de uso | README corrigido nesta entrega, por revisão documental; scripts preservados |
| DEF-006 | Reprodução atual `20261117-154802196-29e46476` | Exportar relatório sem privilégios extras; exportador nativo Pester 3 consultou CIM/WMI e falhou com acesso negado | Sem relatório utilizável; saída de infraestrutura | Corrigido no runner novo com XML próprio sem WMI. Execução `20261117-154951182-4a307157` gerou artefatos; nenhuma permissão extra concedida |
| DEF-007 | Reprodução atual `20261117-154901824-e02807e8` | Mocks deveriam ser contados por caso, com helper acessível no módulo; houve contagem acumulada e helper não encontrado | Sete falsos negativos na suíte: QA-022, QA-027 a QA-032 | Corrigido no harness: `-Scope It` e helper no módulo. Regressão seguinte 43/43, artefato no histórico. Produção não modificada |

### Extensão criar-projeto

| ID | Reprodução | Observado / correção | Regressão |
| --- | --- | --- | --- |
| DEF-008 | PRJ-001 em `20261117-170822514-f6d9c32b` | A regex de nomes usava comparação sem distinção de caixa e aceitava maiúsculas apesar da regra anunciada. Corrigida para `-cnotmatch` | PRJ-001 aprovado em `20261117-171430336-2439193e` |
| DEF-009 | Primeiras duas execuções PRJ e tentativa interrompida | Mocks Pester 3 persistiam no Describe; leitores simulados e filtros de confirmação interferiam em outros casos. O encaminhamento de leitor introduziu PathType nulo e lentidão. Cenário de junction isolado em módulo separado; confirmações reinicializadas | 63/63 em `20261117-171430336-2439193e`; sem mudança nos scripts instalar/verificar |
| DEF-010 | Relato do usuário: Nome qa-playwright e Destino final já terminado em qa-playwright; composição anterior confirmada por inspeção do código | O resolver tratava Destino como pasta-base e acrescentava Nome, planejando a raiz duplicada qa-playwright/qa-playwright e procurando os pacotes no local errado. Destino agora é final; Nome é somente identificação/metadados; relativos usam a localização PowerShell. Não foi afirmado que houve criação física da pasta duplicada | PRJ-021 a PRJ-024 e suíte **67/67** em `20261117-172726440-979f713b`; simulação real somente leitura confirmou manifesto/lock/node_modules/Playwright no destino correto |

## Limitações conhecidas, sem defeito reproduzido adicional

- Descoberta é limitada ao escopo consultado. Software portátil, variantes, nomes de Registro diferentes e alterações concorrentes podem exigir revisão; ausência global não é garantida.
- Um arquivo/registro localizado não prova funcionamento nem versão atualizada. Dependências declaradas não comprovam instalação.
- Não há instalação real validada; recuperação após falha parcial e UI/EULA/UAC não foram exercitadas.
- O runner seleciona Pester 3.4/4.x; execução comprovada somente em 3.4.0. Pester 5 exige migração explícita da suíte, não instalação automática.
- A análise Maven do diagnóstico é textual. Os testes preservam essa semântica, sem prometer resolução completa de dependências.

## Melhorias de usabilidade

As solicitações abaixo decorrem da aplicação parcial relatada em 17/11/2026, registro REAL-20261117-CRIAR-PROJETO-APLICAR. Foram implementadas em 18/11/2026 e verificadas em regressão MOCKADO; não equivalem a nova aplicação real no projeto do aluno.

| ID | Solicitação / motivação | Critério de aceite futuro | Estado |
| --- | --- | --- | --- |
| MEL-001 | Mostrar contagens de criados e preservados no resultado; o usuário confirmou seis presenças com Test-Path, mas não forneceu contagem emitida pelo recurso | Contagens/listas independentes de criados, mantidos, preservados, substituídos, falhos e não executados, inclusive falha parcial | IMPLEMENTADO / regressão MOCKADO PRJ-017 e PRJ-025 a 027; sem validação real |
| MEL-002 | Tornar mais legível o diff individual de package.json, evitando ruído de reindentação | Diff semântico por propriedade e conteúdo final completo antes da aprovação individual | IMPLEMENTADO / regressão MOCKADO PRJ-015/016 e PRJ-028/029; sem validação real |

## Desenvolvimento de 18/11/2026

| ID | Reprodução | Observado / correção | Regressão |
| --- | --- | --- | --- |
| DEF-011 | Execução 20261118-173902141-180c8702, 90 casos, cinco falhas em PRJ-025, FILA-003 e FILA-016 a 018 | Nos testes novos, Should Contain no Pester 3 procurava conteúdo de arquivo em vez de item de coleção; importações repetidas do módulo de verificação geravam módulos homônimos e impediam mocks. Trocadas as assertions por comparação de coleção e importação única | 91/91 na execução 20261118-174026646-87bc1623; casos preservados nas execuções ampliadas. Falhas originais não foram apagadas |

Decisão preventiva de integração: o menu não deve herdar código nativo de uma consulta WinGet anterior depois de conclusão/cancelamento bem-sucedido. Saídas bem-sucedidas dos scripts normalizam LASTEXITCODE; FILA-025 injeta código fictício não zero no worker. Não é relato de falha real do menu no computador.

Limites adicionais: o modo automático delega switches ao manifesto WinGet e não foi exercitado em instalação real; GUI sem verificador funcional permanece pendente e bloqueia continuação. Maven/Mockoon, módulos e dependências continuam fora da aplicação da fila; bancos/serviços e atualizações reais são bloqueados. Consultas de versão não certificam todos os recursos. Consultas Git remotas falharam por conexão nesta sessão, sem prova atual de sincronização com o servidor.

## Achados Playwright + TypeScript — 01/12/2026

| ID | Classificação / origem | Sintoma e hipóteses iniciais | Estado inicial do relato |
| --- | --- | --- | --- |
| DEF-012 | Diagnóstico de dependência/tipagem, impacto médio; RELATADO pelo usuário no VS Code | `Cannot find type definition file for 'node'`. O projeto tinha manifesto próprio e a estrutura foi criada preservando arquivos, sem instalar dependências. Hipóteses ainda não confirmadas no editor: `@types/node` ausente ou fora do alcance da resolução, configuração efetiva diferente ou TypeScript escolhido pelo VS Code | EM INVESTIGACAO; não reproduzido no editor |
| DEF-013 | Defeito de compatibilidade do template, impacto médio; RELATADO pelo usuário no VS Code | `Option 'moduleResolution=node10' is deprecated`. O template contém `moduleResolution: node`; a relação com a versão efetiva de TypeScript e a configuração usada pelo editor ainda precisa de confirmação | EM INVESTIGACAO; não reproduzido no editor |

Na primeira leitura controlada do projeto, sem modificações por esta tarefa: `package.json` declarava somente `@playwright/test: ^1.65.1`, com `type: commonjs`; o pacote local Playwright informava `1.65.1`. Não foram localizados os manifestos locais de TypeScript e `@types/node` nos caminhos pesquisados. O tsconfig lido tinha `types: [node]`, `module: commonjs` e `moduleResolution: node`. Isso sustenta as hipóteses, mas não identifica o TypeScript efetivo do VS Code nem exclui dependências em ancestrais. A recusa de instalação é comportamento autorizado, não falha de instalação do Canivete. A confirmação da causa no editor permanece pendente.

Evidência de regressão antes da correção: `20261201-175257209-ab951ad6`, **MOCKADO**, 103 casos, 101 aprovados e dois falhos. PRJ-031 encontrou `commonjs` no template em vez do par Node16; PRJ-032 confirmou ausência de recomendação explícita de dependências locais ausentes. Não é reprodução dos diagnósticos do VS Code.

Correção pequena: o template passa a `module: Node16` e `moduleResolution: Node16`, mantendo `types: [node]` e noEmit, sem ignoreDeprecations. Node16 respeita o tipo CommonJS/ESM do manifesto e existe desde TypeScript 4.7. Como TypeScript local não foi localizado, não se atribui versão exata ao compilador do projeto/editor. O plano recomenda revisar versões compatíveis de TypeScript e `@types/node` quando não localizados, mesmo se declarados; npm e sobrescrita continuam sujeitos às mesmas autorizações. DEF-012 recebe melhoria de orientação; a ausência de dependências por recusa permanece pendência do usuário. DEF-013 recebe correção do modelo proposto; um tsconfig preservado não é migrado automaticamente.

Referências primárias: [types e pacotes de tipagem visíveis](https://www.typescriptlang.org/tsconfig/types.html), [Node16 desde TypeScript 4.7 e interpretação de package.json](https://www.typescriptlang.org/docs/handbook/release-notes/typescript-4-7.html), [node como alias de node10](https://www.typescriptlang.org/docs/handbook/modules/reference), [depreciação em TypeScript 6](https://www.typescriptlang.org/docs/handbook/release-notes/typescript-6-0.html), [Playwright transpila sem verificar tipos](https://playwright.dev/docs/test-typescript). Compilação TypeScript, execução Playwright e confirmação no editor não foram realizadas; o projeto do aluno não foi modificado.

Estado após regressão `20261201-175923971-06a09296`: **103/103 aprovados, MOCKADO**. DEF-012: orientação de pendências corrigida e aprovada em PRJ-032/033; nenhuma dependência foi instalada por esta tarefa e o diagnóstico do editor não foi declarado resolvido. DEF-013: template corrigido e aprovado em PRJ-031; migração de arquivo existente depende de autorização, com preservação comprovada em fixture por PRJ-034.

Nas consultas posteriores, o manifesto/lockfile e a presença de `@types/node` já diferiam da primeira observação, e o tsconfig passou a NodeNext. São mudanças externas às operações desta tarefa, sem autoria/momento determinados; não se afirma que o projeto permaneceu globalmente igual, nem se desfaz essas mudanças. O [resumo separado](../evidencias/resumos/20261201-prj-tipagem-leitura.json) distingue observações iniciais e snapshots posteriores, registra uma diferença de hash do tsconfig entre snapshots e ressalva que notas iniciais no original intermediário não são simultâneas aos hashes coletados depois. Os originais foram preservados. Essa mudança externa não foi usada como evidência de sucesso do gerador ou de resolução no VS Code.

## Modelo de novo defeito ou melhoria

ID; data/fuso; origem (relato ou reprodução); ambiente; caso de teste; pré-condições; passos mínimos; esperado; observado; impacto; evidência sanitizada; estado; correção; execução de regressão. Não incluir segredos ou declarar causa definitiva sem evidência. Reabrir se a regressão falhar.
