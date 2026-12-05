> Registro histórico de versão anterior. A navegação e validação atuais estão em [ajustes PI V](ajustes-pi-v.md) e no [README](../README.md).

# Release 05 · publicação confirmada

**Status: publicada e validada na URL real.**

- Site: **https://thiago-code-lab.github.io/Dashboards-Tour4Friends/**
- SHA publicado: **`0216dce5f67b83fbb0ba84346a7742dcb4f5ce23`**.
- Deployment: **7629834814**, `github-pages`, concluído com sucesso em **07/11/2026 às 22:40:27 -03:00**.
- [Workflow 42434991331](https://github.com/Thiago-code-lab/Dashboards-Tour4Friends/actions/runs/42434991331): `push` em `main`, jobs `build`, `backend` e `deploy` aprovados.
- [Job de deployment](https://github.com/Thiago-code-lab/Dashboards-Tour4Friends/actions/runs/42434991331/job/128592556866).
- Verificação HTTP: **07/11/2026 às 22:40:56 -03:00**. Testes na URL pública: **22:41:01 a 22:43:21 -03:00**.

O proprietário autorizou explicitamente a Fase B, a integração na ordem #3 → #2 → #1 e a publicação consolidada. As aprovações pendentes em `release-05-readiness.md` são o registro histórico da Fase A e foram superadas por essa autorização. Nenhum backend foi hospedado, serviço pago criado ou domínio adicional utilizado.

## Integração realizada

| Operação | Commit resultante | CI antes da integração seguinte |
| --- | --- | --- |
| [PR #3](https://github.com/Thiago-code-lab/Dashboards-Tour4Friends/pull/3) → Analytics | `ff1ff2534cde29d3a767cbac1db503754fdf5693` | [42434404435](https://github.com/Thiago-code-lab/Dashboards-Tour4Friends/actions/runs/42434404435), aprovada |
| [PR #2](https://github.com/Thiago-code-lab/Dashboards-Tour4Friends/pull/2) → backend | `55e06d70fba761327746fa0fb9049aa3f0a3dc6e` | [42434746490](https://github.com/Thiago-code-lab/Dashboards-Tour4Friends/actions/runs/42434746490), aprovada |
| [PR #1](https://github.com/Thiago-code-lab/Dashboards-Tour4Friends/pull/1) → `main` | `0216dce5f67b83fbb0ba84346a7742dcb4f5ce23` | [42434991331](https://github.com/Thiago-code-lab/Dashboards-Tour4Friends/actions/runs/42434991331), build/backend/deploy aprovados |

Os três PRs foram marcados como prontos antes do respectivo merge e estão encerrados como integrados. Foram usados commits de merge, sem squash, rebase ou force push. SHAs de HEAD, bases e CI foram reconferidos antes de cada operação; o merge exigiu o HEAD esperado.

As três árvores resultantes são exatamente **`447aa3992866fd72ca6591da7e2e7ae56b8c82a7`**, a mesma da candidata aprovada `1917b0b04c4e62f82734c362f7933f155d167632`. Nenhuma versão intermediária foi publicada. Os workflows dos PRs ignoraram o deployment; apenas o push consolidado em `main` publicou.

## Verificação do site servido

Foram baixados por HTTPS e comparados com os hashes do pacote homologado os **22 arquivos estáticos**: HTML, favicon, CSS, JavaScript e chunks dos módulos, além do JSON. Todos responderam HTTP 200 e foram idênticos byte a byte ao build aprovado. A API do GitHub confirmou o deployment bem-sucedido do SHA publicado, na URL esperada.

- `base` preservado: `/Dashboards-Tour4Friends/`.
- `HashRouter` e recargas `/#/` aprovados.
- Build: `VITE_DATA_MODE=demo`, `VITE_API_BASE_URL=''`.
- Identificação visível: **Modo demonstração · dados sintéticos**.
- JSON publicado: SHA-256 **`b9362c92d4e8702eb685a532ee55dd7d9f21e2840ed10f652bad65e25fff237e`**.
- Fingerprint preservado: **`08a268303d7eb582-242655`**.
- Nenhum login, PostgreSQL ou API externa é necessário para explorar os dashboards.

Evidência: `artifacts/release-05-published/http-deployment.json`. A comparação com o pacote aprovado também preserva a verificação de ausência de credenciais realizada na Fase A e repetida na CI.

## Testes executados na URL pública

A suíte existente foi executada em Chromium/Chrome real contra **o endereço público HTTPS**, sem preview local, em desktop e emulação de celular. Foram usadas cópias temporárias dos mesmos quatro arquivos E2E, alterando apenas o destino das evidências para preservar os arquivos da Fase A. Nenhuma expectativa foi removida ou relaxada.

**Resultado: 27 aprovados, uma dispensa intencional de captura duplicada, zero falhas e zero testes instáveis.** Duração: aproximadamente 140 segundos. Capturas adicionais em 1440, 1280, 834 e 390 pixels; menu e foco também exercitados em 360 pixels. Isso é teste de navegador/emulação, não uma alegação de teste em aparelhos físicos de todos os fabricantes.

| Módulo | Navegação pública desktop/celular e recarga |
| --- | --- |
| Visão Geral | Aprovada |
| Demanda e previsões | Aprovada |
| Reservas e comercial | Aprovada |
| Roteiros e destinos | Aprovada |
| Hospedagens e capacidade | Aprovada |
| Operações e alertas | Aprovada |
| Experiência do cliente | Aprovada |
| Financeiro | Aprovada |
| Relatório executivo | Aprovada |
| Sobre e metodologia | Aprovada |

Também foram exercitados gráficos, filtros globais e sua persistência, busca, ordenação, estados vazios, importação inválida sem perda da base, CSV de reservas e estatística, seleção de horizonte/origem de backtesting, três análises estatísticas, previsão, simulador de capacidade e revisão local de alertas. O relatório identificou os cinco integrantes, respondeu ao modo de impressão e gerou PDF de conferência a partir do site publicado. O PDF de conferência é distinto do documento acadêmico de oito páginas preservado na Fase A.

Axe passou nos dez módulos nos dois projetos, nas regras executadas; menu, teclado e foco também passaram. As capturas principais de Visão Geral, Demanda, Laboratório, Reservas, Hospedagens, Operações e Relatório foram inspecionadas visualmente em desktop/celular. Não houve erro de carregamento, erro de console nos fluxos normais ou overflow de página nos cenários testados.

O teste de independência bloqueou `/api/` e todas as origens externas. **Em cada projeto:** dez módulos, dez recargas, 133 requisições estáticas permitidas, **zero tentativas externas/API, zero falhas de requisição e zero erros de página**. Portanto o funcionamento confirmado não depende de um backend disponível.

## Evidências preservadas no workspace

- `artifacts/release-05-published/deployment-ci.json`: execução, jobs e horários.
- `artifacts/release-05-published/main-release-commit.json`: árvore e pais do merge publicado.
- `artifacts/release-05-published/merge-ancestry.json`: ancestralidade das integrações anteriores.
- `artifacts/release-05-published/http-deployment.json`: deployment e hashes dos 22 arquivos servidos.
- `artifacts/release-05-published/playwright-results.json`: resultado estruturado da suíte pública.
- `artifacts/release-05-published/browser-validation.log`: execução completa.
- `artifacts/release-05-published/release-05/network-{desktop,mobile}.json`: ausência de dependência de API/origens externas.
- `artifacts/release-05-published/release-05/{desktop,mobile}-*.png`: capturas completas; `review-*.png` são recortes auxiliares para inspeção.
- `artifacts/release-05-published/t4f-relatorio-verificacao.pdf`: conferência da impressão pública.

As evidências locais não foram anunciadas como downloads públicos. Este registro foi produzido após a confirmação do deployment e dos testes, sem alterar a aplicação publicada nem disparar uma publicação adicional apenas para documentação.

## Problemas, limites e recuperação

**Nenhum erro de publicação foi encontrado nas verificações executadas; nenhuma correção da aplicação foi necessária após os merges.** O controle visual nativo/por extensão do navegador não estava conectado nesta sessão; a validação foi concluída com o navegador real da suíte Playwright, executando JavaScript e interações contra a URL pública, além da inspeção das capturas.

A base continua sintética; faixas de previsão são exploratórias. Revisões e importações em modo demonstração permanecem locais ao navegador. O laboratório conectado continua implementado para execução local; hospedagem de API, dados operacionais e PostgreSQL público continuam fora de escopo. Acessibilidade automatizada não equivale a certificação WCAG completa.

O estado saudável anterior é `5ea96abe019964e1d4e35104a60e5a48c3a172e5`, primeiro pai do merge publicado. Se houver necessidade de rollback, preparar reversão versionada com **`git revert -m 1 0216dce5f67b83fbb0ba84346a7742dcb4f5ce23`**, em branch própria, revisar diferenças e CI e obter autorização para sua publicação. Não executar reset remoto ou force push. Rollback estático não apaga banco nem desfaz migrações. Nenhum rollback foi executado.

**Resultado final: versão consolidada disponível e validada para apresentação no navegador, sem backend obrigatório.**
