# Encerramento do Canivete Suíço

**Desenvolvimento encerrado em 26/12/2026 por decisão do proprietário.** Código, testes, defeitos e evidências ficam preservados como estudo de caso de QA/QE, sem compromisso de manutenção do catálogo ou de instalações futuras. A preparação do ambiente de estudos passa a ser uma atividade independente.

Revisão final para publicação realizada em **27/12/2026**: conferidos os hashes das fontes testadas, os dez resumos derivados do lote e seus originais, os links locais da documentação e a exclusão dos relatórios brutos do versionamento. Não foi necessário executar novamente a suíte, pois seus arquivos e as fontes de produção permaneciam idênticos aos da execução aprovada.

## Problema e resultado

O objetivo era facilitar a preparação de um laboratório de QA após formatar o PC. Foram implementados diagnóstico, catálogo/perfis, planejamento, fila sequencial com consentimento e criador de estrutura que preserva arquivos. O aluno continua responsável por seus exercícios e automações.

O resultado é um protótipo com verificações isoladas e investigações rastreáveis. Não foi demonstrada a reconstrução completa de um Windows limpo nem validada uma matriz de instalações reais. O projeto termina com esses limites publicados.

## Motivo da decisão

O benefício esperado era economizar trabalho em formatações ocasionais. Manter identificadores, descoberta de programas, respostas de launchers, instaladores, contratos e compatibilidade de muitos produtos exigiria esforço recorrente. Isso passou a competir com o objetivo principal do proprietário: estudar e praticar testes de software.

Há sobreposição com recursos do [WinGet](https://learn.microsoft.com/en-us/windows/package-manager/winget/) e do [WinGet Configuration](https://learn.microsoft.com/en-us/windows/package-manager/configuration/). A decisão é contextual: aproveitar ferramentas mantidas pelos fornecedores e concentrar o estudo em qualidade. Não se conclui que utilitários desse tipo sejam inviáveis em todos os contextos.

## Evidência final

Execução [20261226-205150495-325110bb](../evidencias/resumos/20261226-205150495-325110bb.json): **120 executados e aprovados**, zero falhos, pendentes ou ignorados, globalmente **MOCKADO**. São 43 QA, 38 PRJ, 30 FILA e nove MEN. XML/JSON e hashes conferidos; produção preservada durante os testes. Fontes não commitadas identificadas por SHA256; commit de origem null.

Os ajustes finais de encerramento são documentais e não alteram as fontes testadas. A revisão documental verifica coerência, links e privacidade; não é nova execução da suíte. Originais locais permanecem intactos e ignorados. As execuções reprovadas também foram preservadas.

## Lições aprendidas

| Investigação | Aprendizado | Rastreabilidade |
| --- | --- | --- |
| DEF-010, destino duplicado | O significado da entrada faz parte do contrato; normalizar sem mudar o destino | PRJ-021 a 024 |
| DEF-014, compilador ausente | Declaração, pacote instalado e comando disponível são evidências diferentes | PRJ-035 a 038 |
| DEF-015, seleção do menu | Preservar o pedido entre simulação e aplicação | Inspeção e MEN-001 a 004 |
| DEF-016, falha do plano | Uma exceção deve preservar relatório útil sem aplicar parcialmente | FILA-027/028, execução reprovada e regressão |
| DEF-017, erro como versão | Retorno zero e números não bastam para declarar sucesso | Leitura real e FILA-029/030 |
| DEF-007/009/011, harness | A infraestrutura de teste também pode produzir falsos negativos | Histórico de falhas e correções de isolamento |

O [registro de defeitos](defeitos.md) diferencia relatos, inspeção, reprodução e limitações. O [histórico](historico-execucoes.md) vincula resultados e evidências. Nem toda limitação é defeito; relato sem reprodução não demonstra causa.

## Limites preservados

Fila real, npm pelo criador, interface física, contratos/UAC, reinício, recuperação operacional completa, outros Windows/Pester e compatibilidade de todos os pacotes continuam sem validação independente. Não há cobertura por linhas medida. Catálogo e links podem envelhecer. Uso futuro exige revisão própria; não há suporte ou manutenção prometidos.

Os cenários correspondentes permanecem NAO_EXECUTADO. Não serão preenchidos artificialmente nem exigirão instalações apenas para justificar o encerramento. Nenhum programa foi instalado ou removido e nenhum projeto do aluno foi alterado nesta conclusão.

## Portfólio e autoria

O valor está nos riscos escolhidos, testabilidade, investigação, preservação de falhas, regressão e comunicação dos limites. Consulte o [estudo de caso](portfolio.md) e a [estratégia](estrategia-testes.md). As referências foram adotadas em 26/12; não representam endosso dos autores ou aplicação histórica comprovada de seus métodos.

Houve assistência de IA/Codex no desenvolvimento e documentação. O proprietário definiu objetivos, restrições, relatos e decisões. O repositório não presume execução pessoal de todas as análises nem domínio prévio de todas as técnicas. A aprendizagem posterior terá registros próprios.

## Destino do repositório

Preservar o trabalho validado em commit e publicar conforme autorização do proprietário. O histórico Git permite verificar o resultado efetivo. Encerrar o desenvolvimento não apaga os artefatos nem altera automaticamente a opção de arquivamento do GitHub. A meta anterior de entrega operacional em 30/12 foi substituída por este encerramento experimental.
