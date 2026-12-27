# Canivete Suíço — NETO-LAB

**Projeto experimental encerrado em 26/12/2026.** Preservado como estudo de caso de QA/QE, sem compromisso de manutenção. Leia as [conclusões e lições aprendidas](docs/encerramento.md).

Utilitário PowerShell para diagnosticar e preparar um laboratório de QA Automation. **O Canivete prepara o ambiente; o aluno escreve seus testes.** Requer Windows PowerShell 5.1. Não precisa instalar módulos para usar diagnóstico, planejamento ou criação de estrutura.

O [roteiro após formatação](docs/pos-formatacao.md) fica como referência experimental. Para estudar o projeto como portfólio de QA/QE, comece pelo [estudo de caso](docs/portfolio.md) e pela [estratégia de testes](docs/estrategia-testes.md).

Estado final: **120/120 verificações aprovadas, MOCKADO**. Instalações reais e reconstrução completa de um Windows não foram validadas; o encerramento não representa aceitação operacional. Veja o [relatório consolidado](docs/entrega.md) para funcionalidades, evidências e validações reais ainda não executadas.

## Começar

Na raiz do repositório:

```powershell
.\scripts\canivete.ps1
```

O menu oferece diagnóstico, preparação de ambiente e criação de projeto. Começa por simulação; aplicação exige confirmações individuais. Consulte o [guia do usuário](docs/guia-usuario.md) para modos, contratos, falhas e retomada.

```powershell
# Diagnóstico de leitura; versões são opcionais:
.\scripts\verificar.ps1 -Versoes
# Objetos para análise; pode combinar com -Projeto:
.\scripts\verificar.ps1 -Versoes -PassThru
# Plano completo, sem instalação:
.\scripts\instalar.ps1 -Fila -Perfil essencial
.\scripts\instalar.ps1 -Fila -Ferramentas 'Git','VS Code' -Modo INTERATIVO
# Estrutura básica comentada, sem npm:
.\scripts\criar-projeto.ps1 -Tipo playwright-typescript -Nome estudo -Destino 'C:\Dev\estudo' -SomenteEstrutura
# Somente a pasta, também em simulação:
.\scripts\criar-projeto.ps1 -Tipo pasta -Nome estudo -Destino 'C:\Dev\estudo'
```

## Preparação segura

O catálogo JSON centraliza 25 ferramentas e os perfis independentes `essencial`, `apis-bancos` e `avancado`. Seleção por uma ferramenta, múltiplas, perfil ou todas; combinações conflitantes são rejeitadas. Aplicativos Windows, dependências npm/Maven e módulos PowerShell são categorias distintas.

Com `-Fila`, a preparação admite `AUTOMATICO` (padrão, parâmetros silenciosos do WinGet) e `INTERATIVO`. `-Aplicar` solicita instalação real: plano completo, consulta de pacote/versão/termos, confirmação individual, revalidação e execução sequencial. Fixa versão/ID/fonte, bloqueia upgrades e dependências adicionais. Nunca aceita termos da fonte, eleva permissões ou reinicia automaticamente. O aceite dos termos do pacote só é passado ao WinGet depois da frase explícita apresentada ao usuário.

Falha, reinício necessário, detecção inconclusiva ou verificação pendente interrompe a fila. Repetir a seleção reconsulta o computador; ferramentas já verificadas são preservadas. Servidores, dependências de projeto, módulos e métodos não revisados exigem revisão separada. **Atualizações reais, configuração de bancos e serviços e Docker ficam fora da aplicação desta versão.**

Sem `-Fila`, o instalador mantém a interface anterior: simulação e aplicação restrita de Node.js LTS ausente. `-Modo` exige `-Fila`.

## Projetos e preservação

`Destino` é a pasta final; `Nome` é somente identificação. Arquivos diferentes exigem diff e aprovação individual. O diff de `package.json` destaca propriedades e mostra o conteúdo final completo. O resultado distingue criados, mantidos, preservados por recusa, substituídos, falhos e não executados. npm tem autorização separada e pode ser omitido com `-SomenteEstrutura`.

Não gera cenários, `.spec.ts`, Page Objects ou assertions prontas; não inicializa Git nem instala navegadores. Consulte [criar projeto](docs/criar-projeto.md).

## Evidências e limites

A fila e seus bloqueios têm regressões isoladas com mocks; isso **não comprova instalações reais, contratos, UAC, GUI ou compatibilidade física de pacotes**. Aplicativos gráficos sem verificação funcional automática permanecem pendentes e interrompem a fila. Ausência no PATH/Registro não significa ausência global. Serviços encontrados não comprovam conexão com banco; dependências declaradas não comprovam pacotes instalados. O diagnóstico Maven continua textual.

As consultas de versão são opcionais e não validam todos os recursos de uma ferramenta. Não há resolução completa de compatibilidade de projetos, cobertura por linhas ou validação de todos os ambientes Windows/Pester. O relatório da preparação é exibido no terminal; não se usa log histórico como autorização para retomar. Leituras WinGet podem manter cache/logs próprios.

## Desenvolvimento e QA

Leia [AGENTS.md](AGENTS.md) e [docs/qa.md](docs/qa.md) antes dos testes:

```powershell
.\scripts\testar.ps1
```

Use Pester 3.4/4.x já disponível; nenhuma dependência é instalada pelo runner. Durante desenvolvimento, nunca use `-Aplicar` real para validar alterações. Relatórios originais XML/JSON ficam ignorados em `evidencias/execucoes/`; somente cópias derivadas revisadas vão para `evidencias/resumos/`. Fontes não commitadas são identificadas por SHA256, com commit de origem não comprovado.

- [Plano de testes](docs/plano-testes.md) e [histórico de execuções](docs/historico-execucoes.md).
- [Defeitos, melhorias e limitações](docs/defeitos.md).
- [Política de evidências](evidencias/README.md) e [resumos revisados](evidencias/resumos/README.md).
- [Lista de revisão para versionamento](docs/versionamento-qa.md).

Resultados históricos não são transferidos automaticamente para novas fontes. Estado atual, contagens e limitações comprovadas estão no histórico de execuções. O computador NETO-LAB não é declarado completamente preparado por resultados mockados.
