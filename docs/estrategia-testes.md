# Estratégia de testes e fundamentos

Adotada explicitamente em 26/12/2026 para a conclusão e apresentação do Canivete. Os registros anteriores são preservados com sua metodologia e evidência originais; esta fundamentação não é atribuída retrospectivamente às sessões históricas.

## Contexto e missão

O proprietário quer reconstruir seu ambiente de QA após formatar o computador, sem perder projetos nem instalar algo por engano. O produto prepara o laboratório; os exercícios pertencem ao aluno. Investigamos principalmente alterações sem consentimento, perda de arquivos, decisões baseadas em informação incompleta e falsas declarações de sucesso. A quantidade de casos é inventário de verificações, não medida de qualidade ou cobertura por linhas.

## Referências e decisões aplicadas

James Bach e Michael Bolton distinguem investigação de qualidade das verificações que ferramentas conseguem executar. Aqui, Pester verifica expectativas programadas; a revisão de riscos, interpretação de falhas e investigação dos relatos fazem parte do trabalho de teste. Uma aprovação em mocks não responde se um instalador funciona no Windows real. Referência: [Testing and Checking Refined](https://www.satisfice.com/blog/archives/856).

Elisabeth Hendrickson descreve missões exploratórias com foco, variação e aprendizado. Aplicamos missões que orientam uma investigação sem fixar antecipadamente todos os passos. Variamos respostas, sequências, falhas de consulta e estados entre planejamento e aplicação; descobertas relevantes viram regressões repetíveis. Referências primárias: [Explore It!, editora](https://pragprog.com/titles/ehxta/explore-it/), [trecho sobre charters](https://media.pragprog.com/titles/ehxta/charters.pdf) e [trecho sobre estados](https://media.pragprog.com/titles/ehxta/states.pdf).

Os princípios de testes orientados pelo contexto apoiam escolher técnicas conforme a necessidade das pessoas e reconhecer limites dos oráculos. Neste projeto, preservar dados e bloquear decisões inconclusivas tem prioridade sobre automatizar todos os cliques. Referência: [Context-Driven Testing](https://context-driven-testing.com/). Esta é uma adaptação do projeto, sem alegação de certificação, endosso dos autores ou execução de uma metodologia completa.

## Riscos, perguntas e oráculos

| Risco | Pergunta investigada | Oráculo e evidência | Cobertura existente |
| --- | --- | --- | --- |
| Alteração não autorizada | Uma recusa realmente impede efeitos externos? | Contadores de chamadas às barreiras; nenhum instalador/npm real | QA-025/026, FILA-005/014, PRJ-015/036/037, MEN-002/004/009 |
| Perda de trabalho | Arquivos diferentes e destino existente são preservados? | Hashes de fixtures antes/depois e listas de ações | PRJ-014 a 017, PRJ-021 a 029, PRJ-034 |
| Sucesso aparente | Retorno zero basta quando o programa não funciona? | Resultado estruturado deve manter pendência e interromper sequência | QA-030/031, FILA-008/016/017, PRJ-020 |
| Estado mudou | O plano ainda é válido após consentimento? | Reconsulta e comparação de metadados; contador de instalação permanece zero | FILA-013, QA-032 |
| Seleção mudou | A passagem de simulação para aplicação mantém o pedido? | Captura das duas chamadas do menu com cópias dos parâmetros | MEN-001/006 |
| Diagnóstico falhou | Uma falha inicial produz relatório útil sem aplicar parcialmente? | Resultado por item, código de revisão e zero chamadas de mutação | FILA-027/028 |
| Dependência confundida | Declaração ou pacote de nome parecido comprova compilador? | Manifestos fictícios e dependências efetivamente localizadas | PRJ-032 a 038 |
| Versão falsa | Uma mensagem de erro contendo números pode parecer uma versão? | Rejeitar erro de launcher mesmo com retorno zero e manter diagnóstico inconclusivo | FILA-029, DEF-017 |
| Evidência exagerada | Um relatório aprovado corresponde às fontes apresentadas? | Concordância XML/JSON e SHA256; origem não comprovada fica null | Runner e revisão dos resumos |

Um hash igual comprova igualdade de bytes dos arquivos comparados, não ausência de qualquer efeito no computador. Um mock comprova o comportamento do código sob respostas simuladas, não a fidelidade dessas respostas ao serviço real. Um registro no inventário não comprova funcionamento. Esses limites precisam acompanhar a conclusão.

## Missões de exploração

| Missão | Foco e recursos | Informação procurada | Estado |
| --- | --- | --- | --- |
| EXP-001 | Explorar transições do menu com respostas simuladas e chamadas bloqueadas | Divergência de seleção, autorização implícita e tratamento de erro | Revisão e experimentos isolados em 26/12; MEN-001 a 009, DEF-015 |
| EXP-002 | Explorar indisponibilidade de consultas antes da primeira instalação usando injeção de exceções | Relatório incompleto, aplicação parcial ou continuação indevida | Experimentos isolados em 26/12; FILA-027/028, DEF-016 |
| EXP-003 | Explorar uma preparação em Windows descartável, com instalador e rede reais | Contratos, UAC, PATH em novo terminal, interrupção e retomada | NAO_EXECUTADO; exige ambiente e autorização específicos |
| EXP-004 | Explorar o roteiro após formatação com uma pessoa que não conhece os scripts | Dúvidas de linguagem e passos ausentes na experiência real | NAO_EXECUTADO; revisão documental não substitui sessão com usuário |
| EXP-005 | Examinar saídas reais do diagnóstico e variar respostas do launcher em função isolada | Falso positivo de versão e publicação acidental de mensagem local | Leitura REAL_CONTROLADO separada da regressão MOCKADO FILA-029; DEF-017 |

As duas primeiras missões são exploração assistida por código e inspeção, com classificação global MOCKADO nos relatórios automatizados. Não são sessões manuais de interface nem experiências realizadas pessoalmente pelo proprietário. Não foram medidos tempos de sessão exploratória; a duração do runner é outra medida.

## Fluxo de descoberta e registro

1. Formular risco e pergunta, considerando o uso real desejado.
2. Escolher variação e oráculo; deixar explícito o que ficará fora da observação.
3. Executar dentro das barreiras e preservar o resultado original, inclusive a falha.
4. Distinguir defeito do produto, problema do harness, limitação e relato ainda não reproduzido.
5. Registrar em [defeitos](defeitos.md), corrigir quando houver fundamento e criar regressão pertinente.
6. Vincular fontes, execução e conclusão no [histórico](historico-execucoes.md).

## Critério de saída

Suíte segura aprovada sem casos ignorados/pendentes, fontes preservadas durante o teste, defeitos corrigidos com regressão, documentação coerente e limitações publicadas. A entrega técnica pode ser candidata a uso sem afirmar aprovação de instalações reais. A aceitação operacional após formatação continua dependente de EXP-003/004.

No encerramento decidido em 26/12/2026, o critério final passou a ser preservar o trabalho validado e comunicar os limites. EXP-003/004 continuam NAO_EXECUTADO; não há compromisso de aceitação operacional. Ver [conclusões](encerramento.md).
