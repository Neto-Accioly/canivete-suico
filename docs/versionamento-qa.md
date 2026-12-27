# Encerramento experimental — 26/12/2026

Autorização atual: commits e push dos ajustes revisados/validados. Preservado o lote anterior DEF-014, agora revisado com a conclusão. Nenhuma instalação ou alteração do projeto do aluno. Branch main; remoto confirmado por consulta e fetch em 7ed4393. Os quatro commits anteriores 94ad7a2, 06d6ba5, 25244d2 e d908d96 foram revisados especificamente: catálogo/ordem/métodos, integração da fila, diagnóstico, gerador, barreiras/worker e registros de evidência. Sem trabalho estranho ao projeto ou reescrita de histórico.

Validação final: 20261226-205150495-325110bb, **120/120 MOCKADO**. Fontes finais, XML/JSON e hashes conferidos; originais intactos e ignorados; derivados com commit de origem null. DEF-016/017 possuem execuções reprovadas preservadas e regressão aprovada; DEF-015 identificado por inspeção com regressões do menu.

Lista explícita do lote atual para revisão do índice:

- Produção: scripts/canivete.ps1, scripts/criar-projeto.ps1, scripts/fila.ps1, scripts/verificar.ps1.
- QA: scripts/testar.ps1, tests/CriarProjeto.Tests.ps1, tests/Fila.Tests.ps1, tests/Menu.Tests.ps1, tests/TestSupport.ps1.
- Documentação: README.md, docs/criar-projeto.md, docs/defeitos.md, docs/guia-usuario.md, docs/historico-execucoes.md, docs/plano-testes.md, docs/qa.md, docs/versionamento-qa.md, docs/estrategia-testes.md, docs/portfolio.md, docs/pos-formatacao.md, docs/entrega.md, docs/encerramento.md, evidencias/resumos/README.md.
- Derivados anteriores pendentes: evidencias/resumos/20261201-180619803-9238458d.json e evidencias/resumos/20261201-180720368-5c7b014e.json.
- Derivados de hoje: evidencias/resumos/20261226-203300872-d7eb80e5.json, evidencias/resumos/20261226-203708274-587cf564.json, evidencias/resumos/20261226-204552805-713221ce.json, evidencias/resumos/20261226-204832195-6382eeaf.json, evidencias/resumos/20261226-205024528-6be99609.json, evidencias/resumos/20261226-205150495-325110bb.json, evidencias/resumos/20261226-diagnostico-leitura.json e evidencias/resumos/20261226-diagnostico-leitura-apos-correcao.json.

Não adicionar brutos ou ignorados. Conferir índice exato, dados locais nos derivados e links relativos antes do commit; push normal, sem force, após revisão. Cenários operacionais não realizados permanecem NAO_EXECUTADO, sem obrigação futura. Não publicar mocks como certificação de instalações.

## Histórico de preparação

# Investigação DEF-014 — 01/12/2026

Lote restrito à detecção/orientação de typescript ausente. A detecção e as autorizações existentes foram confirmadas, sem reescrita; a mensagem e o README gerado passam a distinguir typescript do pacote tsc. Partida limpa no HEAD observado `d908d96`. Nenhuma instalação, consulta/modificação ao projeto externo ou push. Não foi criado commit neste lote.

Validação final `20261201-180720368-5c7b014e`: **107/107, MOCKADO**, após primeira execução de 107 casos com um falho na explicação do pacote correto. XML/JSON e hashes finais conferidos; originais preservados e ignorados. Cópias derivadas com commit de origem null, sem atribuição ao HEAD.

Lista explícita para eventual revisão de versionamento:

- `scripts/criar-projeto.ps1`, `scripts/testar.ps1`, `tests/CriarProjeto.Tests.ps1`.
- `docs/criar-projeto.md`, `docs/defeitos.md`, `docs/plano-testes.md`, `docs/historico-execucoes.md`, `docs/versionamento-qa.md`.
- `evidencias/resumos/20261201-180619803-9238458d.json`, `evidencias/resumos/20261201-180720368-5c7b014e.json`.

Não adicionar brutos, arquivos ignorados ou trabalho anterior já commitado. Os testes com tsc@2.0.4 usam metadados fictícios, não evidência de instalação ou download. Preservar a distinção entre relato externo e regressão MOCKADO.

## Histórico das revisões anteriores

# Lote de correção de tipagem Playwright — 01/12/2026

Autorização específica para correção pequena, regressões seguras e um commit local; sem instalações, alterações no projeto existente ou push. Partida limpa no HEAD observado `25244d2`. O trabalho anterior já estava commitado e não é incluído novamente neste lote.

Validado por `20261201-175923971-06a09296`: **103/103, MOCKADO**, após reproduzir duas regressões do gerador em `20261201-175257209-ab951ad6` (101 aprovados / 2 falhos). Fontes e XML/JSON conferidos. Commit de origem null nos resumos; HEAD observado não é atribuído retroativamente à execução.

Lista explícita do commit autorizado:

- Produção e QA: `scripts/criar-projeto.ps1`, `scripts/testar.ps1`, `tests/CriarProjeto.Tests.ps1`.
- Documentação: `docs/criar-projeto.md`, `docs/defeitos.md`, `docs/plano-testes.md`, `docs/historico-execucoes.md`, `docs/versionamento-qa.md`.
- Cópias derivadas: `evidencias/resumos/20261201-175257209-ab951ad6.json`, `evidencias/resumos/20261201-175923971-06a09296.json`, `evidencias/resumos/20261201-prj-tipagem-leitura.json`.

Revisar o diff e índice desses 11 arquivos antes do commit, sem adição indiscriminada ou force de ignorados. Originais ficam locais e intactos. A leitura externa é evidência separada, com ressalva de mudanças entre consultas e notas iniciais não simultâneas aos hashes intermediários. Não usar essas mudanças externas como evidência de que o gerador modificou o projeto ou resolveu os avisos no editor. As cópias derivadas usam somente caminhos relativos e metadados mínimos, sem usuário/hostname/credenciais.

## Histórico das revisões anteriores

# Revisão autorizada para commits locais — 01/12/2026

O usuário autorizou revisar o trabalho pendente, executar a suíte segura e criar commits locais organizados, preservando suas alterações, sem push ou instalações reais. Os 27 candidatos anteriores foram revisados; as 13 fontes conferiram com a execução de 18/11 e permaneceram intactas. O índice estava vazio. O novo resumo de 01/12 eleva o lote a 28 arquivos; as seções anteriores abaixo permanecem como histórico.

Validação: `20261201-170922310-f390a44d`, **99/99 aprovados, MOCKADO**, PowerShell 5.1 / Pester 3.4 local. XML/JSON e hashes de fontes conferidos. A cópia derivada declara commit de origem null, pois a execução precede os commits locais. Os originais permanecem ignorados e não serão incluídos.

Divisão revisada, com inclusão explícita de cada arquivo:

1. **Funcionalidades (6 arquivos):** `config/ferramentas.json`, `scripts/canivete.ps1`, `scripts/criar-projeto.ps1`, `scripts/fila.ps1`, `scripts/instalar.ps1`, `scripts/verificar.ps1`. Fila, menu, diagnóstico opcional de versões e melhorias do criador constituem o lote de produção revisado.
2. **QA (6 arquivos):** `scripts/testar.ps1`, `tests/CriarProjeto.Tests.ps1`, `tests/Fila.Tests.ps1`, `tests/Invoke-SafeScenario.ps1`, `tests/TestSupport.ps1`, `docs/plano-testes.md`. Regressões e barreiras correspondentes às funcionalidades, dependentes do primeiro lote.
3. **Documentação/evidências (16 arquivos):** `README.md`, `docs/criar-projeto.md`, `docs/defeitos.md`, `docs/guia-usuario.md`, `docs/historico-execucoes.md`, `docs/qa.md`, `docs/versionamento-qa.md`, `evidencias/resumos/README.md` e os oito JSON abaixo:
   - `evidencias/resumos/20261118-173902141-180c8702.json`
   - `evidencias/resumos/20261118-174026646-87bc1623.json`
   - `evidencias/resumos/20261118-174317425-87e4195f.json`
   - `evidencias/resumos/20261118-174514026-83c1effb.json`
   - `evidencias/resumos/20261118-174650375-fd85e6d0.json`
   - `evidencias/resumos/20261118-174802926-781dd9f5.json`
   - `evidencias/resumos/20261118-diagnostico-leitura.json`
   - `evidencias/resumos/20261201-170922310-f390a44d.json`

Revisar índice e diff de cada lote antes de confirmar seu commit. Não utilizar adição indiscriminada, force de ignorados ou inclusão de brutos. A execução falha histórica permanece falha e é versionada como evidência revisada de DEF-011, não como código aprovado. As cópias derivadas foram conferidas contra os originais e revisadas para dados pessoais, caminhos absolutos e padrões de credenciais.

Somente documentação de revisão e o novo resumo foram acrescentados nesta etapa; nenhuma alteração anterior foi descartada. Nenhum push ou operação remota integra a autorização. Os commits locais não validam instalação real nem reconfirmam o estado do ambiente NETO-LAB.

## Histórico das revisões anteriores

# Revisão de versionamento — 18/11/2026

Esta seção substitui a lista de candidatos de 17/11 para o trabalho atual. A seção antiga abaixo é histórica: suas afirmações de fontes inalteradas e MEL pendentes descrevem aquela revisão, não a entrega atual. Nenhum arquivo foi staged; nenhum commit ou push foi realizado nesta missão. A árvore inicial estava limpa, e os candidatos atuais foram produzidos nesta sessão.

A execução final `20261118-174802926-781dd9f5` aprovou **99/99**, globalmente MOCKADO: 43 QA, 30 PRJ e 26 FILA. Os hashes das fontes atuais foram comparados ao resumo e XML/JSON foram conferidos. Commit de origem null; os SHA256 identificam fontes da cópia de trabalho. A leitura real do ambiente é evidência separada, não validação de instalação.

Lista explícita para futura revisão/staging, sem adição indiscriminada:

- Produção/configuração: `config/ferramentas.json`, `scripts/instalar.ps1`, `scripts/verificar.ps1`, `scripts/criar-projeto.ps1`, `scripts/fila.ps1`, `scripts/canivete.ps1`.
- QA: `scripts/testar.ps1`, `tests/CriarProjeto.Tests.ps1`, `tests/Fila.Tests.ps1`, `tests/TestSupport.ps1`, `tests/Invoke-SafeScenario.ps1`.
- Documentação: `README.md`, `docs/guia-usuario.md`, `docs/criar-projeto.md`, `docs/qa.md`, `docs/plano-testes.md`, `docs/defeitos.md`, `docs/historico-execucoes.md`, `docs/versionamento-qa.md`, `evidencias/resumos/README.md`.
- Resumos derivados novos em `evidencias/resumos/`: `20261118-173902141-180c8702.json`, `20261118-174026646-87bc1623.json`, `20261118-174317425-87e4195f.json`, `20261118-174514026-83c1effb.json`, `20261118-174650375-fd85e6d0.json`, `20261118-174802926-781dd9f5.json`, `20261118-diagnostico-leitura.json`.

Revisar a diferença exata e cada candidato novo; conferir `git diff --check` e os hashes do resumo final antes de preparar commits locais. Não incluir brutos, projeto do aluno, arquivos ignorados ou alterações alheias. Os resumos derivados foram revisados para caminhos absolutos, usuário e hostname; não levam stacktraces nem mensagens de erro de testes. As cópias originais XML/JSON foram preservadas e permanecem ignoradas. Sem push autorizado; sincronização com servidor não confirmada por indisponibilidade de conexão.

## Revisão histórica de 17/11/2026

# Preparação para versionamento da Estrutura Básica Comentada

Revisão de 17/11/2026. Nenhum commit, push, instalação ou alteração de produção foi executado nesta preparação. Somente este guia foi atualizado; os candidatos abaixo não foram adicionados ao índice.

## Evidências conferidas

A execução `20261117-172726440-979f713b` é **MOCKADO, 67/67 aprovados**, sem falhas, ignorados ou pendentes: 43 casos QA e 24 casos PRJ. A classificação global inclui mocks de operações externas, análise estática e leitura controlada; não comprova instalação real. Ambiente registrado: PowerShell 5.1.26100.9818, Pester 3.4.0, processo de 64 bits.

JSON e XML originais concordam com o [resumo revisado](../evidencias/resumos/20261117-172726440-979f713b.json). Os hashes de ambos os originais e das dez fontes registradas foram conferidos. As fontes testadas permanecem iguais; não foi necessário repetir a suíte. Os originais permanecem locais, inalterados e ignorados em `evidencias/execucoes/`. As execuções anteriores, inclusive falhas, permanecem históricas.

**Commit de origem não comprovado: `null`.** A correspondência por SHA256 não atribui retroativamente a execução ao HEAD ou a um commit futuro.

DEF-010 está coberto por PRJ-021 a PRJ-024: destino absoluto final sem duplicar Nome, projeto novo, caminho relativo e caminhos inseguros. Código, testes e documentação usam Destino como pasta final; Nome é identificação/metadados.

A aplicação em qa-playwright de 17/11/2026 é **REAL_CONTROLADO / RELATADO**, registrada no [resumo do relato](../evidencias/resumos/20261117-criar-projeto-aplicacao-relato.json). A mensagem do usuário informa confirmação de criação, recusa de substituição de package.json, `ARQUIVOS_PRESERVADOS; DEPENDENCIAS_NAO_EXECUTADAS` e seis presenças posteriores via Test-Path. Não há log bruto anexado, código de saída comprovado, hashes anteriores nem validação independente nesta revisão. Não inferir contagem de arquivos efetivamente criados apenas da presença posterior.

**MEL-001 e MEL-002 continuam PENDENTE — somente registrado**: contagem de criados/preservados e diff legível do package.json. Não são funcionalidades entregues neste lote.

## Lista explícita e divisão proposta

São 23 candidatos: 12 modificados e 11 novos (contando a fixture como arquivo). Arquivos já versionados e inalterados não precisam ser adicionados novamente. Os comandos abaixo são propostas para autorização posterior, não foram executados. Executar na raiz do repositório, revisando cada índice antes do respectivo commit.

### 1. Funcionalidade

```powershell
git add -- scripts/criar-projeto.ps1
git diff --cached --check
git diff --cached --stat
git diff --cached
git commit -m "feat: adiciona estrutura comentada Playwright com destino final"
```

O script preserva simulação padrão, confirmações separadas para criação e npm, proteção de projetos existentes e escopo didático: o aluno escreve seus testes. Não inicializa Git nem gera testes resolvidos. A aprovação mockada não substitui validação real de todos os caminhos de aplicação.

### 2. Testes, fixture e plano

```powershell
$testes = @(
    'scripts/testar.ps1'
    'tests/CriarProjeto.Tests.ps1'
    'tests/TestSupport.ps1'
    'tests/fixtures/projeto-playwright/package.json'
    'tests/fixtures/README.md'
    'docs/plano-testes.md'
)
git add -- $testes
git diff --cached --check
git diff --cached --stat
git diff --cached
git commit -m "test: cobre estrutura comentada e regressao DEF-010"
```

A fixture é sintética; não é cópia do projeto do aluno. A suíte QA original permanece preservada. O runner inclui os novos casos e mantém as barreiras de operações externas.

### 3. Documentação e resumos sanitizados

```powershell
$documentacao = @(
    'AGENTS.md'
    'README.md'
    'docs/criar-projeto.md'
    'docs/defeitos.md'
    'docs/historico-execucoes.md'
    'docs/qa.md'
    'docs/versionamento-qa.md'
    'evidencias/README.md'
    'evidencias/resumos/README.md'
    'evidencias/resumos/20261117-170822514-f6d9c32b.json'
    'evidencias/resumos/20261117-170957796-626fc625.json'
    'evidencias/resumos/20261117-171430336-2439193e.json'
    'evidencias/resumos/20261117-172726440-979f713b.json'
    'evidencias/resumos/20261117-playwright-simulacao-existente.json'
    'evidencias/resumos/20261117-playwright-destino-final-simulacao.json'
    'evidencias/resumos/20261117-criar-projeto-aplicacao-relato.json'
)
git add -- $documentacao
git diff --cached --check
git diff --cached --stat
git diff --cached
git commit -m "docs: registra evidencias e limites da estrutura comentada"
git status -sb
```

## Privacidade e exclusões

A inspeção dos candidatos e a busca por caminhos de perfil pessoal e padrões comuns de credenciais não identificaram dados sensíveis. Os resumos publicados usam dados mínimos e sanitizados; não incluem os logs brutos. Exemplos de caminhos e fixtures dos testes não representam arquivos do aluno. Essa revisão não é garantia universal de detecção de segredos; revisar o diff exato antes de publicar.

`.gitignore` mantém originais de execução, logs, temporários, .env, node_modules e relatórios brutos fora do lote. Não foram encontrados brutos ou arquivos do projeto do aluno entre os arquivos rastreados/candidatos. Os originais JSON/XML da execução aprovada estão ignorados e seus hashes conferem. Nunca usar `git add .` nem forçar arquivos ignorados. Ignore não protege arquivos já rastreados.

`scripts/instalar.ps1`, `scripts/verificar.ps1` e `config/ferramentas.json` estão sem diff e ficam fora deste lote. `.gitignore` já está versionado e não precisou mudar. O projeto externo qa-playwright não foi alterado nesta preparação.

`git diff --stat` mostra apenas mudanças rastreadas; os arquivos novos aparecem em `git status -sb` e só entrarão no diff do índice após autorização de staging. Nenhum arquivo foi staged nesta revisão. Os commits propostos dependem da sequência funcionalidade, testes e documentação; não realizar push sem autorização.
