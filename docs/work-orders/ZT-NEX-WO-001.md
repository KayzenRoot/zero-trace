# ZT-NEX-WO-001 | Plano de migração e piloto executável

**02/12/2026 · Issue #37 · Pai #3 · Risco ELEVATED · Piloto autorizado pelo proprietário**

## Resultado esperado

Migrar o ZERO TRACE para NEX Engine com o mesmo escopo de produto e aceites do GDD, preservando a referência Unity para comparação e regressões. A primeira entrega é o piloto isolado em `nex/`. A mudança da fundação canônica é uma decisão posterior à evidência do corte.

## Sequência de execução

| Etapa | Entrega e prova de aceite |
| --- | --- |
| 01 SDK e piloto | Fixar o binário e versão observados. Abrir um checkout limpo no NEX Editor, executar apartamento em Forward+, demonstrar interface en-US/pt-BR, foco e abertura/fechamento do computador. Exportar Windows x64 privado com template oficial da mesma versão, registrar hash e iniciar o binário. |
| 02 Domínio e persistência | Extrair a biblioteca C# pura e as regras do protótipo sob contrato independente. Qualificar a edição .NET suportada pelo NEX e os testes em CI. Se a edição instalada limitar o uso de C#, propor uma implementação de domínio revisada e exigir equivalência por fixtures e replay determinista antes de substituir. Fixar estado, saves versionados, caminhos próprios, retomada, falha/retry e pagamento idempotente nas etapas aplicáveis. Ler saves antigos apenas por migração reversível comprovada com cópias descartáveis. |
| 03 Paridade do protótipo | Portar entrada, movimento em primeira pessoa, colisões, apartamento, computador, fluxo sintético, save/reload e idiomas. Comparar ao protótipo integrado das PRs #30/#33. Avaliar o Terminal da PR #35 como trabalho separado somente após o aceite aplicável. Manter a simulação isolada, sem acesso a shell, rede real ou arquivos do host. Executar regressão de estado, foco, teclado, escala 150% e retomada. |
| 04 Qualidade visual | Comparar capturas Unity/NEX com câmera, enquadramento, resolução e alvo visual equivalentes. Validar material, iluminação, sombras, reflexos, contraste, tipografia, desempenho e estabilidade. Usar 1080p, alvo 60 FPS e perfil low 30 FPS no hardware homologado conforme TestPlan. Medir frame time fora do modo de captura. Revisão visual e aceite independente são obrigatórios para alegar paridade. |
| 05 Qualificação da fundação | Fixar runner, runner do SDK ou binário equivalente comprovado, SDK .NET se aplicável e export template. Executar compilação/importação, testes unitários e integração, artefato Windows em fonte confiável, smoke em Windows limpo e checks do commit. Provar licenças e avisos de redistribuição para engine, NEX e arte. Auditar e propor substituição formal do gate Unity em ADR-001/009/010 e DoD, com checkpoint atualizado somente na integração aprovada. |
| 06 Corte | Revisar #36/PR #28 com resultado aprovado do gate substituto. Reconciliar PR #35 sem descartar o histórico. Trocar o ponto de entrada canônico quando a nova fundação estiver pronta. Preservar SHA e trilha de rollback da Unity. Fechar #37 e só então fechar #3 se a fundação cumprir o DoD revisado. |
| 07 Produção | Retomar #4–#20 pela ordem canônica. V0.1 10 missões/9 apps, V0.2 25/13, V0.5 170/26 e V1.0 420/30. Qualificar backend, Steam, direitos, acessibilidade, suporte, recuperação e publicação por marco. Manter #21 condicional. |

## Limites do piloto

- Não conta como conteúdo canônico, port completo de gameplay, CI de release, ou aceite de paridade. Salva a referência Unity por SHA. Mantém PRs #28 e #35 como histórico aberto até seus gates de disposição.
- O SDK local usa Forward+ e o projeto atual tem apresentação de primeira pessoa. O piloto usa esse renderizador, geometria autoral com primitivas e paleta da VisualSpec. Não inclui marcas, logos, câmera isométrica ou ativos de redistribuição pendente do template.
- A verificação headless cobre cena, estados, foco e idiomas. O binário é distribuído apenas após qualificação de licenças e do gate Steam. O primeiro artefato fica local, fora do Git.

## Incremento com domínio C# e progresso

Na mesma PR #38, a Etapa 02 passou a compilar os dois arquivos originais de domínio em uma biblioteca .NET sem referência à Unity ou ao Godot. O computador usa a biblioteca via uma ponte C# e o recorte de E-mail, Academia e Arquivos já executa o exercício. O adaptador de persistência usa um arquivo v1 no diretório próprio do NEX. A substituição do arquivo final é o ponto de commit. Temporários não são fontes de retomada. A migração de saves Unity requer uma etapa separada, com cópias descartáveis e critérios de rollback.

## Proposta de Checkpoint Delta

Registrar a direção do proprietário, o piloto, o parecer e os gates restantes. Somente o corte da Etapa 06 pode mudar os requisitos canônicos de QA-01 ou o estado de D01. Até lá, o checkpoint integrado permanece a fonte de estado e D02 continua bloqueado.

[ADR-016](../adr/ZT-ADR-016.md) · [Context Lock](../locks/ZT-NEX-WO-001.json) · [Evidence Bundle](../evidence/ZT-NEX-WO-001/execution.md).
