# ZT-NEX-WO-001 | Evidência do piloto

**02/12/2026 · Issue #37 · Corte pendente**

- Base: `6ee689a0591774073b8231b5f2cdb9e056f71808`. Source Check: 23 fingerprints críticos e 2 SHA-256 canônicos, registrados no [Context Lock](../../locks/ZT-NEX-WO-001.json).
- NEX SDK 0.1.0 já instalado. O editor reportou `4.7.2.stable.official.ed1daf0bf`. SHA-256 `ab1824f85bfd8e0e4128182c000c4003a3e042245b2967848d089b2a04b22424`, idêntico ao executável dentro do [ZIP oficial 4.7.2](https://github.com/godotengine/godot-builds/releases/tag/4.7.2-stable). O ZIP foi verificado contra o digest oficial.
- Smoke local `--headless --path nex --script res://tests/verify_pilot.gd --quit-after 300`: exit 0 e `ZT_NEX_PILOT_SMOKE_OK`. Cobre câmera/geometria, foco, abrir e fechar computador e ida e volta en-US/pt-BR.
- Render local: Vulkan 1.4.351, Forward+, NVIDIA GeForce RTX 5050. A [captura 1280×720](pilot-forward-plus.png) inspecionada mostra o apartamento, as duas temperaturas de luz, monitor e foco inicial. SHA-256 do PNG: `e409a2e318309f4549557185c7b8a5bab34489579c1f44632f637b26ba49f360`. Render em modo de gravação, sem usar os tempos como benchmark.
- Importação limpa e export Windows Desktop em cópia isolada do projeto. Template oficial 4.7.2 conferido com SHA-256 `f298490b8d44d934be425a5a65a51bf15f422428b229a06a6e11d9ffea248011`. A cópia recebeu apenas o caminho temporário do template. O primeiro ensaio apontou campos de filtro ausentes no preset. A correção foi validada em nova cópia.
- Executável PE x64 com 109.278.184 bytes, SHA-256 `79a42b84f965ec82bfdc32d998c46365625b82c938547dc00c65a521de2dce89`. O player exportado iniciou com `--headless --quit-after 3`, registrou `ZT_NEX_PILOT_READY` e terminou sem erro. Artefato local fora do repositório.
- O workflow `nex-pilot` valida o ZIP afixado, a identidade do editor e o smoke em Windows. O resultado do GitHub será anotado sobre o HEAD publicado na PR. Ainda falta qualificar export em CI.
- O piloto usa GDScript na apresentação. Port do domínio, fluxo jogável, física/movimento, compatibilidade de saves, comparação formal 1080p, benchmark, licenças de distribuição e revisão independente estão pendentes. A Unity permanece como referência integrada.
