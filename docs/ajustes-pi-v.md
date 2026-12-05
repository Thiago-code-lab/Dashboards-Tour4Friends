# Conferência do roteiro de ajustes PI V

Referência: “Roteiro de ajustes - PI V (3).txt”. Revisão local de 04/12/2026.

## Já implementado ao iniciar esta revisão

- Gerador de orçamento separado dos cinco painéis e nomes novos no menu.
- Mapa Leaflet compartilhado, sete roteiros, seleção de cidade/linha, parceiros e contratos por data.
- Seis modos de acessibilidade, persistência local, teclado e menu fora do filtro.
- Busca de cliente, preenchimento pela reserva/lead e PDF preliminar.
- Planilha estrutural importada, notas 1–5, consulta de hospedagem, cálculo de noites, prioridades, parceiros elegíveis, fallback e lista copiável.

## Finalizado nesta revisão

- Retirada das páginas, rotas e componentes de Experiência, Financeiro, Operações, Relatório e Metodologia.
- Visão geral com quatro KPIs operacionais, um aviso de capacidade e exportação gerencial CSV; removidos NPS, receita, ticket, gráficos financeiros e painéis de alerta.
- Narrativas de demanda, saídas e conversão sem referências aos indicadores retirados.
- Removidas satisfação/bootstrap e anomalias da página Demanda; cálculos que deixaram de ter consumidores não são executados por essa página.
- Roteiros com as cinco colunas especificadas; retirados NPS, notas, margem e matriz de rentabilidade. Receita e custo da tabela foram preservados pela solicitação específica de Daniel.
- Importação CSV corrigida para converter e validar quantidade de quartos; regressão de ida e volta do arquivo relacional.
- Testes E2E migrados para os cinco painéis e orçamento, rotas removidas, exportações e limites reais do histórico 2027.
- README, apresentação, auditoria e gerador de PDF acadêmico ajustados à navegação e fontes atuais.

## Dependências externas

- Modelo visual oficial do PDF: ausente. O PDF funcional permanece preliminar, sem alegar fidelidade ao modelo da empresa.
- Respostas originais do formulário: ausentes. Não se inventam preferências; reserva/lead cadastrado é a origem explícita do preenchimento.
- Imagens de referência e slides editáveis da P2: não foram fornecidos. O relatório e as capturas da aplicação podem ser regenerados; não há apresentação PPT/PPTX no projeto para editar.

## Evidências

Os resultados da execução e a inspeção visual estão registrados ao final desta revisão. Documentos antigos de entrega e release descrevem versões anteriores e não devem ser usados como prova da interface atual. Não houve publicação remota nesta revisão.

### Resultado da verificação

- 207 testes Vitest aprovados em 14 arquivos.
- Build de produção e TypeScript aprovados.
- 46 testes E2E aprovados em desktop e celular; mais 10 verificações direcionadas após o ajuste final dos rótulos dos gráficos.
- Auditoria final: 36 combinações (seis páginas × seis resoluções), sem overflow, erros de página ou violações nas regras Axe executadas. Não equivale a certificação WCAG completa.
- Snapshot atual e fixture histórica validados; pacote de publicação íntegro e verificação de credenciais aprovada.
- PDF acadêmico com seis páginas regenerado e inspecionado visualmente. Capturas das telas retiradas foram removidas da pasta de evidências atuais.
- Correções adicionais: início de Hospedagem em categoria com contratos existentes; etapas extensas em grade responsiva; cabeçalhos permitem quebra dos botões; rótulos dos gráficos sem corte.
- Testes conectados migrados para independência da demonstração, sessão, autorização e persistência da API histórica, sem exigir controles removidos da interface. Sua execução local não foi concluída: o PostgreSQL descartável configurado em 127.0.0.1:55432 está indisponível e o Docker Desktop está desligado. Nenhuma aprovação dessa suíte é alegada.

A demonstração atual permanece baseada no snapshot relacional. Esta revisão não migra o banco histórico do laboratório para EUR nem conecta o site a operações reais.
