# ZT-D01-WO-001-QA-01/CD-02 | Reconciliação da base

**02/12/2026 · Issue #36 · Pai #3 · PR #28 · QA-01 BLOCKED**

A execução de CI Unity continua condicionada à ADR-009 e aos critérios do Work Order. Este delta prepara a base atual e registra o impedimento que permanece.

## Evidência do Git

- Base integrada `6ee689a0591774073b8231b5f2cdb9e056f71808`. HEAD anterior da PR `dd1ab1e2d2359e9a0d4a90cb68ca4ef1552beee1`. Base histórica comum `1b72c6773fc9edd39c44239ec127a75d7ca9d158`.
- `git merge-tree` reproduziu o conflito em `docs/Decisions.md`. O candidato mantém a versão de `main` e as entradas ADR-011 (bootstrap restrito) e ADR-012 (proposta) da branch. `docs/Checkpoint.md` coincide com `main`. O registro anterior de início de execução permanece no histórico Git.
- O [Context Lock do CD-02](../../locks/ZT-D01-WO-001-QA-01-CD-02.json) vincula **141/141 blobs de projeto, 29/29 fingerprints críticos e 2/2 SHA-256 canônicos**. Os 122/122 blobs históricos conferem com a base original. A base atual acrescentou 19 arquivos e mudou 7, sem remoções. `Packages/` e `ProjectSettings/` conferem com a base histórica.
- Os dois locks históricos, a evidência CD-01 e as ADRs 011 e 012 foram mantidos com os mesmos blobs. O checkout foi isolado e usou parâmetros temporários LF. A PR #35 preserva rastreabilidade separada.
- A issue de acompanhamento de QA-01 é [#36](https://github.com/KayzenRoot/zero-trace/issues/36). A referência histórica a “issue #28” identifica a PR de execução.
- `python .github/scripts/validate_docs.py` retornou `DOCS_VALIDATION_OK`. A verificação de whitespace do CD-02 passou. A comparação completa da PR com `main` ainda aponta formatação Markdown herdada em três documentos históricos, preservados sem edição.

## Gates para execução

| Gate | Estado | Prova necessária |
| --- | --- | --- |
| Base e lock da correção | CANDIDATE | Revalidar os fingerprints e CI deste HEAD na revisão da PR. |
| AC02–AC04 | BLOCKED | A Unity deve confirmar a oferta da conta, a elegibilidade com Personal, os controles de custo efetivos e a disponibilidade de Windows Micro com Editor 6000.3.29f1. Validar escopo mínimo do acesso e do gatilho GitHub. |
| AC05–AC08 | NOT RUN | Na base aprovada, inventariar os testes efetivamente detectados, executar EditMode/PlayMode, produzir artefato Windows x64/Mono, testar idiomas no executável e inspecionar ausência de ferramentas Pipeline. |
| AC09–AC10 | BLOCKED | Provar status de CI Unity no commit, registrar custo/uso, obter auditoria independente e integrar conforme a governança. |

A documentação pública ainda usa “Start free trial” no caminho Free e descreve bloqueio quando a franquia termina. Esses dados não resolvem os termos, o corte efetivo ou a disponibilidade para esta conta. A documentação pública de Git descreve autenticação e conexão. A publicação de um check no SHA exato continua pendente de demonstração. [Onboarding DevOps](https://docs.unity.com/en-us/devops/get-started-end-users) · [Plano Free](https://docs.unity.com/en-us/devops/pricing/free-plan) · [Conexão Git](https://docs.unity.com/en-us/build-automation/get-started-with-build-automation/connect-your-version-control-system)

## Próxima decisão externa

Usar a [minuta sanitizada do CD-01](CD-01-free-entitlement-qualification.md) no [suporte oficial da Unity](https://support.unity.com/hc/en-us/requests/new). O proprietário opera autenticação e consentimentos do formulário. Perguntar especificamente sobre o projeto existente, a oferta Free com Personal, conversão/cobrança e cap de minutos/armazenamento/egress, Windows Micro com o patch fixado, testes por tipo e publicação de status no GitHub para o SHA exato. Guardar resposta sanitizada e retomar a avaliação de AC02–AC04. Se a rota for incompatível, registrar a negativa e avaliar alternativa licenciada com decisão explícita de arquitetura antes de qualquer execução.

Estado do produto nesta correção: CI documental apenas. QA-01/D01 continuam incompletos e D02 segue bloqueado. Nenhum teste ou build Unity foi executado neste delta. A publicação da correção e o CI documental serão identificados no corpo da PR.
