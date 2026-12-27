# Canivete Suíço como estudo de caso de QA e QE

Projeto experimental encerrado em 26/12/2026. Material preservado como referência, sem manutenção prometida. Consulte as [conclusões](encerramento.md).

O problema é pessoal e concreto: reconstruir um laboratório de QA depois de formatar o PC, preservando trabalho e consentimento. A solução é um utilitário PowerShell 5.1 com diagnóstico, planejamento, fila sequencial e estrutura inicial de projetos. O aluno continua responsável por seus testes de aprendizagem.

## Como estudar este repositório

| Pergunta | Onde procurar | O que observar |
| --- | --- | --- |
| Por que estes testes existem? | [Estratégia](estrategia-testes.md) | Risco, pergunta, oráculo, escolha da técnica e limite da conclusão |
| O que foi especificado? | [Plano de testes](plano-testes.md) | Cenários, pré-condições, resultados esperados e IDs |
| O que deu errado? | [Registro de defeitos](defeitos.md) | Origem, reprodução, diferença entre produto e harness, correção e regressão |
| O que foi efetivamente executado? | [Histórico](historico-execucoes.md) e [resumos](../evidencias/resumos/README.md) | Falhas preservadas, resultados, tipo de execução e SHA256 |
| Como evitar efeitos reais nos testes? | [QA](qa.md), `tests/TestSupport.ps1` e worker | Barreiras, instrumentação, mocks no módulo e processo filho |
| Como o produto seria usado? | [Roteiro após formatação](pos-formatacao.md) | Jornada real, aplicação limitada, falhas e retomada |

## Casos para leitura crítica

**Destino duplicado, DEF-010:** parta do relato e compare o contrato Nome/Destino com PRJ-021 a 024. O interesse está em preservar o significado de uma entrada e os arquivos existentes. A regressão não autoriza reconstruir ações históricas sem evidência.

**Compilador ausente, DEF-014:** examine PRJ-035 a 038. Um nome de comando parecido não comprova que o pacote correto está disponível. A recusa de npm é uma decisão válida. A primeira falha e a execução seguinte aprovada mostram como se restringiu a correção à orientação necessária.

**Falha no plano, DEF-016:** compare FILA-027/028, a execução reprovada e o tratamento posterior em `Invoke-FilaPreparacao`. Pergunte se os itens anteriores podem ser aplicados quando o plano completo não foi obtido, e se o relatório continua útil após uma exceção.

**Testes com falsos negativos, DEF-007/009/011:** investigue por que uma falha pode pertencer ao harness e não ao produto. Mocks contaminados e semântica de assertions também precisam de diagnóstico, sem apagar as execuções reprovadas.

## Autoria e apresentação honesta

O proprietário definiu o problema, os objetivos, restrições e relatos de uso. O desenvolvimento, desenho de verificações, revisão e documentação desta etapa tiveram assistência de IA/Codex. Estes artefatos não demonstram que o proprietário executou pessoalmente todas as análises ou já domina todas as técnicas. As atividades de estudo e validações pessoais futuras devem ser registradas separadamente, com data e evidência.

As referências a Bach, Bolton e Hendrickson fundamentam decisões documentadas a partir de 26/12/2026; não representam endosso dos autores, certificação ou aplicação histórica comprovada de seus métodos.

Para uma entrevista, explique o problema, acompanhe um defeito até a regressão e discuta uma limitação que o teste não elimina. A capacidade de interpretar uma evidência e reconhecer uma incerteza será mais informativa que apenas mostrar o número de casos aprovados.
