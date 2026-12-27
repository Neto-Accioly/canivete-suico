# Registro técnico no encerramento — 26/12/2026

Estado final: **projeto experimental encerrado em 26/12/2026**. Funcionalidades e evidências são preservadas como estudo de caso, sem compromisso de manutenção ou certificação de instalações. A decisão substitui a meta anterior de entrega operacional em 30/12. Veja as [conclusões](encerramento.md).

## Funcionalidades disponíveis

| Necessidade | Implementação | Limite de aceitação |
| --- | --- | --- |
| Diagnosticar ambiente | PATH, Registro, serviços, versões opcionais e dependências declaradas | Ausência não é global; erros de acesso e versões inconclusivas são reportados |
| Escolher ferramentas | Catálogo de 25 entradas, três perfis, nomes/CSV, seleção numérica no instalador e todas | Categorias e métodos são distintos; perfil não implica instalação de tudo |
| Planejar | INSTALAR, ATUALIZAR, MANTER e REVISAR | Atualizações são recomendações; não há upgrade real automático |
| Preparar em sequência | Fila AUTOMATICO/INTERATIVO, consentimento por pacote, reconsulta e verificação | Sem validação independente de downloads, contratos/UAC ou todas as combinações reais |
| Interromper e retomar | Cancelamento, falha, reinício necessário, pendência e reconsulta do estado | Sem rollback, reinício ou repetição automáticos; GUI pode exigir seleção separada |
| Criar estrutura | Pasta ou Playwright/TypeScript, destino final, diff, preservação e npm separado | Não gera testes resolvidos; não executa testes do aluno nem instala browsers |
| Observar ações | Contagens MEL-001, diff semântico MEL-002 e relatório por ferramenta | Resultados da preparação ficam no terminal; não há banco de histórico operacional |
| Usar e estudar | Guias, riscos, defeitos, estratégia e evidências rastreáveis | Assistência de IA declarada; aprendizagem pessoal futura não presumida |

Nesta conclusão foram revisadas as mudanças TypeScript que já estavam pendentes e corrigidos DEF-015 (reutilização da seleção do menu), DEF-016 (relatório quando o plano falha) e DEF-017 (saída de erro aceita como versão). Os registros distinguem inspeção, reprodução isolada e observação real de leitura.

## Qualidade e evidência

Execução final [20261226-205150495-325110bb](../evidencias/resumos/20261226-205150495-325110bb.json): **120 executados, 120 aprovados, zero falhos, pendentes ou ignorados**, globalmente MOCKADO. São 43 QA, 38 PRJ, 30 FILA e nove MEN, em Windows PowerShell 5.1/Pester 3.4 local. XML e JSON conferem; fontes de produção preservadas durante a execução e hashes finais conferidos. O aviso de IO fictícia PRJ-017 é esperado.

As execuções reprovadas também foram preservadas: FILA-027/028 expuseram a perda de relatório; FILA-029 confirmou falso positivo de versão. O [histórico](historico-execucoes.md) registra toda a sequência. Fontes eram da cópia de trabalho, identificadas por SHA256, com commit de origem null. O commit criado depois não é atribuído retroativamente como origem da execução.

## Ambiente observado nesta entrega

Leitura real controlada, sem instalações nem projeto externo: Git respondeu `2.56.0.windows.4`, Node `v26.13.1` e npm `11.20.0`. VS Code foi localizado, mas o launcher retornou erro na sandbox; sua versão/funcionalidade permanece inconclusiva. WinGet e Python foram somente localizados. Java, javac, Maven, TypeScript CLI, k6, Docker CLI, mysql e mongosh não foram localizados no PATH consultado.

Consultas ao Registro e serviços falharam no contexto da sandbox; aplicações gráficas e bancos não foram declarados ausentes. Não foi consultado o projeto do aluno. Os [dois registros de leitura](../evidencias/resumos/20261226-diagnostico-leitura-apos-correcao.json) mantêm a distinção entre observação e comprovação funcional. O NETO-LAB não foi declarado completamente preparado.

## Validações operacionais não executadas

O cenário não realizado para aceitação operacional é **MAN-003 / EXP-003**, em Windows descartável ou ambiente explicitamente autorizado, fora da suíte de desenvolvimento. Deve observar o fluxo de consentimento, pacote real, retorno, PATH em novo terminal, nova simulação e preservação do item já verificado. Precisa manter transcrição original local e resumo sanitizado. Não instalar algo desnecessário apenas para aumentar a contagem de testes.

A hipótese anterior de usar JDK 21 como candidato não foi executada. Ele fazia parte da prioridade original, mas não ter sido localizado no PATH não comprova ausência global. Eventuais instalações para os estudos seguintes serão atividade independente, com inventário e consentimento próprios. Nenhuma instalação foi iniciada nesta entrega.

Maven, Mockoon, Allure e Pester têm procedimentos separados; servidores e configuração de bancos exigem revisão de dados/backups e consentimento próprio. Docker continua adiado. Pester 4, outros Windows/arquiteturas, interface física, EULA/UAC, reinício e compatibilidade completa de pacotes continuam NAO_EXECUTADO em validação independente. Não há cobertura por linhas medida.

## Git e publicação

O proprietário autorizou commits e push em 26/12/2026. A consulta remota e o fetch confirmaram `main` no commit `7ed4393` antes desta publicação. Os quatro commits locais anteriores foram revisados especificamente quanto ao catálogo, integração da fila, diagnóstico, criador, isolamento e registros históricos; não se presume sincronização apenas pela referência local. A lista exata da entrega está em [versionamento de QA](versionamento-qa.md).

Brutos permanecem ignorados e intactos; somente derivados revisados são candidatos ao Git. O resultado efetivo do commit/push é informado na entrega do chat e pode ser conferido no histórico Git; este documento não antecipa sucesso de publicação.

## Referências de uso e estudo

Execute `scripts/canivete.ps1` no Windows PowerShell 5.1 a partir da raiz. Siga o [roteiro após formatação](pos-formatacao.md), use o [guia](guia-usuario.md) para interpretar o resumo e consulte o [estudo de caso](portfolio.md) para acompanhar decisões, defeitos e regressões. A [estratégia](estrategia-testes.md) explicita as referências adotadas nesta etapa e os limites dos oráculos.

O encerramento não depende de executar cenários reais pendentes. Instalações para os estudos seguintes serão atividade separada, fora da validação do Canivete. Os guias ficam como referência experimental, sem suporte ou atualização prometidos.
