# QA do NETO-LAB

## Estado de conclusão — 26/12/2026

O runner inclui quatro arquivos de suíte: QA, CriarProjeto, Fila e Menu. As referências a 43/67 casos nas seções históricas abaixo descrevem etapas anteriores; a contagem e os resultados atuais estão no [histórico](historico-execucoes.md). A [estratégia](estrategia-testes.md) relaciona riscos, perguntas, oráculos e referências para estudar o trabalho como portfólio.

O menu agora oferece funções testáveis, mas `Invoke-ScriptMenu` é substituída por BARREIRA_QA ao importar funções no harness. MEN nunca chama os scripts reais, mesmo quando simula Aplicar. A barreira exige mocks explícitos no módulo; não foi afrouxada a análise de novas invocações nativas. Todos os testes continuam globalmente MOCKADO. A consulta real de diagnóstico é registrada separadamente, inclusive erros de acesso da sandbox.

## Atualização de desenvolvimento — 18/11/2026

Além das camadas históricas descritas abaixo, `scripts/fila.ps1` reúne política, ordenação, revalidação, comandos WinGet e verificações da fila. É carregado pelo instalador somente com `-Fila`; o caminho legado do Node é preservado. `scripts/canivete.ps1` apresenta o menu. O catálogo concentra seleção e ordem; servidores e operações fora do WinGet não são aplicados pela fila.

O runner inclui `tests/Fila.Tests.ps1` e protege por SHA256 também fila e menu. `TestSupport.ps1` bloqueia instalação, metadados, versões e confirmação da fila, além das barreiras originais. O worker remove explicitamente o dot-source da fila original e injeta somente funções instrumentadas antes dos mocks. Mudança nesse ponto de carregamento falha fechada. As chamadas de instalação permanecem falsas inclusive nos cenários de aplicação.

PRJ-025 a 030 cobrem contagens, diff e modos pasta/somente estrutura. FILA cobre sequência, modos, falhas, retomada por reconsulta, reinício, bloqueios e diagnóstico opcional de versões. As contagens anteriores de 43/67 casos abaixo são históricas; consultar as novas execuções no histórico para o total vigente. A classificação global continua MOCKADO. A leitura real de diagnóstico é um registro REAL_CONTROLADO separado, sem instalar ou consultar o projeto do aluno.

O aviso “Falha de IO fictícia” emitido por PRJ-017 é esperado no cenário de falha; não representa escrita real nem falha do runner. Confirmar o resultado no JSON/XML, não pelo aviso isolado. Confirmações físicas do menu, UI, UAC, termos e instalações reais continuam sem validação independente.

Esta documentação descreve o estado atual do projeto e como testá-lo sem instalar programas. O diagnóstico `verificar.ps1` é de leitura. O `instalar.ps1` simula por padrão e tem uma aplicação real restrita ao Node.js LTS; essa aplicação **não faz parte dos testes reais do ambiente**.

## Comece aqui

1. Leia o [plano de testes](plano-testes.md), os [defeitos](defeitos.md) e o [histórico](historico-execucoes.md).
2. Use Windows PowerShell 5.1 com Pester 3.4 ou 4.x **já instalado**. A sessão inicial tem Pester 3.4.0; compatibilidade com 4.x é prevista, mas precisa de execução própria. Pester 5 não é selecionado pelo runner porque a suíte usa a sintaxe clássica do Pester 3/4. Nenhum módulo é instalado/atualizado automaticamente.
3. Na raiz do repositório, execute:

   ```powershell
   .\scripts\testar.ps1
   ```

4. Confira código de saída e `evidencias/execucoes/<id>/resumo.json`. O XML `pester.nunit.xml` contém detalhes de falhas; o JSONL `historico-local.jsonl` registra execuções concluídas. Nada disso é publicado por padrão.
5. Se uma política bloquear scripts, não use `Set-ExecutionPolicy` para mudar o computador. Nesta sessão de desenvolvimento o runner foi iniciado em processo filho com `powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\scripts\testar.ps1`; a opção vale apenas para aquele processo. Os workers usam a mesma abordagem de processo isolado. Isso não desativa a sandbox nem concede administração.

O runner retorna `0` quando todos os testes passam e os arquivos de produção mantêm seus hashes; `1` para falha, pendência ou execução incompleta; `2` para erro de infraestrutura. Não confunda esses códigos com os resultados individuais dos cenários instrumentados do instalador.

## O que cada camada comprova

### Classificação global, técnica e resultado são eixos separados

| `tipo_execucao` | Critério |
| --- | --- |
| `MOCKADO` | Execução isolada; operações externas substituídas por mocks/barreiras. Pode incluir verificações estáticas, execução de funções e leitura controlada de arquivos reais. Não valida instalação real. É a classificação global da suíte: 43 casos originais e 24 casos PRJ. |
| `REAL_CONTROLADO` | Execução contra componentes reais em ambiente/escopo controlado e autorizado, com evidências. Não significa necessariamente instalação; exige registrar quais operações reais ocorreram. A suíte atual não produz este tipo. |
| `MANUAL` | Caso executado por uma pessoa, com passos, ambiente, resultado e evidências registrados. Um relato isolado não comprova execução manual. |
| `NAO_EXECUTADO` | Cenário não realizado; não possui resultado de aprovação nem evidência de execução. |

O runner fixa `MOCKADO`; não oferece um parâmetro que permita rotular a mesma suíte como real. No JSON, `tipo_execucao` descreve a execução completa e `casos[].tecnicas` descreve as técnicas de cada teste. Por exemplo, QA-005 lê o catálogo real de forma controlada e QA-017 usa mocks; ambos pertencem à mesma execução global `MOCKADO`. O resultado `APROVADO` e o grau de comprovação documental são informações independentes desse tipo.

As técnicas são anotações do desenho do caso, não telemetria de cobertura. Um caso falho pode parar antes de exercer todas as suas etapas; acrescentar técnicas ao resumo não muda isso nem comprova caminhos não alcançados.

No XML, o tipo está em `test-results/test-suite/properties/property[@name='tipo_execucao']`, usando metadados de suite no formato NUnit. A raiz, os atributos existentes, os nomes, contagens e o caminho `test-suite/results/test-case` permanecem iguais. As técnicas individuais estão no JSON e no plano, sem atributos customizados nos casos XML. A compatibilidade verificada é estrutural com os leitores existentes; não representa certificação contra todos os consumidores/esquemas NUnit.

Os resumos antigos revisados recebem classificação **retrospectiva na cópia derivada**, identificada na proveniência. XML/JSON originais sem o campo permanecem intactos; não dizer que já continham a classificação. O erro de exportação sem resultado utilizável continua erro de infraestrutura, não execução aprovada.

- **Análise estática:** o parser verifica sintaxe; a inspeção de AST verifica os comandos permitidos. Uma sintaxe válida não comprova funcionamento.
- **Testes de funções:** verificam catálogo, seleção, interpretação de evidências, planejamento e bloqueios com entradas controladas.
- **Fluxo principal instrumentado:** um processo filho executa uma cópia em memória do bloco principal com dependências falsas. Comprova ramificações e códigos de saída, mas não a instalação real nem a passagem de arrays nativos diretamente para `powershell.exe -File instalar.ps1`.
- **Consultas reais anteriores:** os resultados disponíveis na conversa são observações da sessão, não artefatos preservados no repositório. Não são reexecutados por esta suíte nem convertidos automaticamente em execução `REAL_CONTROLADO` ou `MANUAL` comprovada.
- **Instalação real pela rotina `-Aplicar`:** continua não validada. Em 17/11/2026, o usuário relatou instalação bem-sucedida por WinGet direto, registrada separadamente como `REAL_CONTROLADO` / `RELATADO`; isso não comprova o fluxo de confirmação, bloqueios ou verificação da rotina, nem UI/EULA/UAC/reboot.

`INSTALAR` no plano não significa programa instalado. `ATUALIZAR` é recomendação simulada; nenhum upgrade real é implementado. `MANTER` significa que a consulta reconhecida não listou atualização, sem garantir a versão mais recente de todas as fontes. `REVISAR` bloqueia aplicação quando faltam evidências.

## Como o isolamento funciona

`TestSupport.ps1` analisa os arquivos de produção, extrai suas funções e não executa seus blocos principais. Funções que chamam WinGet, instaladores ou executáveis de versão são substituídas por barreiras que lançam `BARREIRA_QA` se chamadas sem mock. Consultas globais ao Registro e à disponibilidade do WinGet também são neutralizadas. Uma nova invocação nativa fora das funções conhecidas interrompe a instrumentação para revisão.

Os mocks Pester são instalados dentro de `QaInstalador`. As asserções de chamadas usam o escopo `It`, evitando contagens acumuladas entre testes. Dados artificiais ficam em `tests/fixtures/`. Os testes de VS Code usam arquivos/metadados falsos; não afirmam que o editor está instalado neste computador.

`Invoke-SafeScenario.ps1` aplica primeiro as barreiras e depois substitui consultas, confirmação, instalação e verificação por funções falsas. Somente essa cópia em memória pode receber `-Aplicar` na suíte. O worker nunca chama o instalador original por `-File`. O timeout encerra apenas o processo filho criado pelo próprio teste.

O teste da confirmação física não é automatizado: nos cenários de aplicação ela é uma resposta simulada. Os testes comprovam que o código chama a confirmação e respeita cancelamento; não devem ser apresentados como validação da experiência humana de confirmação.

## Evidências e dados sensíveis

O exportador XML desta suíte usa os resultados do Pester diretamente. Não usa o exportador nativo do Pester 3, que tentou consultar CIM/WMI e falhou com acesso negado na primeira tentativa. Não é necessário elevar permissões para gerar o relatório.

Relatórios brutos podem conter caminhos pessoais em mensagens de erro. O resumo omite erro/stacktrace, usuário, hostname e PATH; inclui data, versões do ambiente, casos e hashes de origem. Ainda assim, revise qualquer resumo antes de copiá-lo para `evidencias/resumos/`. Use identificadores de execução, não capturas de tela ou inventários pessoais desnecessários.

Estados documentais:

| Estado | Significado |
| --- | --- |
| COMPROVADO POR ARTEFATO | Execução atual vinculada a um relatório existente e aos hashes das fontes. Mocks continuam sendo mocks. |
| OBSERVADO NA SESSÃO | Resultado apareceu na conversa, sem relatório bruto arquivado. |
| RELATADO | Informação fornecida por uma pessoa, sem reprodução arquivada. |
| NÃO EXECUTADO | Existe cenário ou intenção, sem teste correspondente concluído. |
| ERRO DE INFRAESTRUTURA | O ambiente/runner impediu obter um resultado utilizável; não contar como aprovação. |

## Manutenção durante desenvolvimento

### Cenário de PATH após instalação direta

No [relato de 17/11/2026](historico-execucoes.md), o inventário indicava Node `26.13.1` e a chamada por caminho completo retornava `v26.13.1`, embora `node` e `npm.cmd` ainda não fossem encontrados pelo PATH da sessão existente. Após atualização **somente da sessão**, as chamadas curtas funcionaram; npm retornou `11.20.0` e `Get-Command node` apontou `C:\Program Files\nodejs\node.exe`.

Esse comportamento é compatível com uma sessão que ainda mantém o PATH anterior à instalação. A causa específica não foi medida independentemente. Distinguir instalação/inventário, funcionamento por caminho completo e descoberta no PATH evita interpretar automaticamente “comando não encontrado” como “programa não instalado”. O comando exato de ajuste não foi fornecido e não foi reconstruído como evidência. Não foi comprovado comportamento em novo terminal ou alteração persistente do PATH.

O tipo `REAL_CONTROLADO` descreve o procedimento real informado; `RELATADO` descreve a força da evidência recebida. Nenhuma verificação real foi repetida nesta documentação. Os testes QA-033 a QA-035 continuam mocks da verificação e do PATH temporário, não provas dessa instalação.

Para cada mudança funcional: atualize casos e fixtures pertinentes, execute a suíte segura, registre a execução (inclusive falhas), vincule defeitos reproduzidos e só então atualize o estado da correção. Não reutilize um relatório antigo como evidência de um novo hash de produção. O `AGENTS.md` torna esse fluxo parte das orientações do repositório.

Mantenha IDs existentes; acrescente novos IDs para novos comportamentos. As contagens 25/5/13/15 são contratos da versão atual do catálogo: uma expansão autorizada exige atualizar o catálogo, os testes e o plano juntos. As rotinas de produção foram preservadas nesta entrega.

## Limites atuais

### Extensão de estrutura comentada

`tests/CriarProjeto.Tests.ps1` contém 24 casos `PRJ-001` a `PRJ-024` junto aos 43 casos originais: total **67**, todos globalmente `MOCKADO`. PRJ-021 a PRJ-024 cobrem a regressão de Destino final, projeto novo e normalização de caminhos. Os testes usam fixtures temporárias controladas, leitura de arquivos e mocks de escrita, confirmação e npm; o arquivo de produção não é executado com `-Aplicar`. As barreiras adicionais são `New-PastaProjeto`, `Write-ArquivoProjeto`, `Confirm-AcaoProjeto`, `Invoke-DependenciasProjeto` e `Invoke-VersaoAmbienteProjeto`.

O runner executa as duas suítes e inclui o gerador de projeto e suas fontes/fixtures nos hashes. Os resumos antigos de 43 casos permanecem históricos, sem reescrita ou aprovação transferida. Para a semântica do recurso e autorizações, consulte [criar projeto](criar-projeto.md).

Para preparar uma publicação, siga [versionamento de QA](versionamento-qa.md). O resumo das 15:58 foi conferido na revisão anterior; a mudança posterior do gerador e do teste de contrato exigiu uma nova execução `MOCKADO`. As evidências continuam vinculadas aos respectivos SHA256, sem commit de origem comprovado; não transferir aprovação antiga para fontes alteradas.

Sem instalação real, rede, WinGet real, consulta real ao Registro ou serviços nos cenários automatizados do instalador. Não há medição de cobertura por linhas, teste de todas as versões/arquiteturas do Windows, certificação de segurança, validação de UI nem garantia contra alterações concorrentes externas. O diagnóstico Maven é textual e as dependências Node são declarações. A evidência de um teste falso nunca comprova uma ferramenta instalada.
