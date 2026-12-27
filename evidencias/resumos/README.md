# Resumos revisados

Conclusão de 26/12/2026: seis execuções MOCKADO preservam baseline, ampliação do menu, duas regressões reprovadas e correções. A final `20261226-205150495-325110bb.json` registra **120/120**, fontes SHA256 conferidas e commit de origem null. Ver [histórico](../../docs/historico-execucoes.md). Os dois derivados `20261226-diagnostico-leitura*.json` são REAL_CONTROLADO apenas de leitura, separados da suíte; o inicial teve uma saída de erro aceita como versão (DEF-017), omitida na cópia com ressalva explícita. Originais não foram editados. Os dois resumos de 01/12 às 18h registram DEF-014 e continuam históricos.

`20261201-170922310-f390a44d.json` registra a nova validação para commits locais: **99/99 aprovados, MOCKADO**, fontes da cópia de trabalho com SHA256 conferido e commit de origem null. XML/JSON originais permanecem inalterados e ignorados; somente a cópia derivada revisada é candidata a versionamento. Não houve instalação real.

Atualização de 18/11/2026: seis resumos derivados da suíte documentam a tentativa inicial com cinco falhas do harness e as execuções ampliadas seguintes. A última, `20261118-174802926-781dd9f5`, aprovou 99/99 casos MOCKADO. Cada cópia registra hashes dos originais e commit de origem null. Os JSON/XML originais permanecem locais, ignorados e inalterados. Os resultados históricos de 43/67 testes abaixo não são reclassificados nem transferidos a fontes novas.

`20261118-diagnostico-leitura.json` é REAL_CONTROLADO / COMPROVADO POR ARTEFATO limitado a leitura de PATH/Registro/serviços e consultas opcionais de versão. É cópia derivada que remove caminhos, fontes e observações; contém o hash do original local. Não contém instalação, consulta de projetos dos alunos ou validação de WinGet funcional. Não integra as contagens da suíte.

Somente JSON sanitizado após revisão manual. O runner não publica nem copia resultados automaticamente para esta pasta.

Antes de copiar: remover caminhos absolutos, usuário, hostname, PATH, tokens e detalhes de erro sensíveis; manter data/ambiente mínimo, contagens, IDs dos casos e hashes. Não alterar os resultados reais. Para execuções falhas, preservar o estado falho e vincular a execução posterior que validou a correção.

Os resumos Pester são evidências dos testes isolados, sem instalação real. A ausência do XML bruto versionado é deliberada por privacidade; seu hash pode ser verificado contra o arquivo local original quando disponível. Registros externos de procedimentos reais devem indicar separadamente tipo, origem e grau de comprovação.

O campo global `tipo_execucao` dos resumos da suíte é `MOCKADO`; `casos[].tecnicas` separa mocks, estática e leitura controlada. Atribuições retrospectivas devem ser marcadas na proveniência, sem alterar resultados ou originais. Os outros tipos previstos são `REAL_CONTROLADO`, `MANUAL` e `NAO_EXECUTADO`.

`20261117-node-lts-winget-direto-relato.json` documenta exclusivamente o relato do usuário: `REAL_CONTROLADO`, grau `RELATADO`, sem log bruto e sem reprodução independente. Não é resultado Pester, não valida `-Aplicar` e não aumenta nem reclassifica os 43 testes automatizados.

`20261117-criar-projeto-aplicacao-relato.json` documenta aplicação parcial de `criar-projeto.ps1 -Aplicar` informada pelo usuário. Tipo `REAL_CONTROLADO`, grau `RELATADO`; seis presenças Test-Path relatadas, sem código de saída numérico, logs ou hashes anteriores. A substituição do manifesto foi recusada e npm não foi executado; não inferir que houve pergunta ou recusa explícita de npm. Manter os testes mockados separados.
