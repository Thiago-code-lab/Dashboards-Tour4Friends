# Implementação 03 — hospedagens de referência e comparação comercial

Branch `feature/hospedagens-comparacao-03`, criada sobre `58b05df`, da branch `feature/roteiros-documentais-02`. Os PRs #4 e #5 foram inspecionados e estavam abertos: esta entrega contém ambas as implementações e será revisada por PR encadeado ao #5, sem merge automático. A CI aceita essa base; deployment continua restrito a push em `main`.

## Fonte recebida e rastreabilidade

`src/lib/commercial/data/T4F_fontes_para_Codex_2027.json` é uma cópia integral do JSON fornecido pelo grupo. SHA-256 calculado: `b389444a8973ea800b905bf684558ffc88da60fe9686735e5ddd946f36fb5752`. A validação Zod exige versão 1, 60 etapas ordenadas, três sugestões por etapa, seis linhas comerciais distintas, tipos numéricos, categorias reconhecidas, fontes e status não verificado. Conteúdo inválido é rejeitado; não existe preenchimento sintético para dados ausentes.

| Percurso de referência | Fonte identificada no JSON | Etapas | Soma das distâncias | Sugestões |
| --- | --- | ---: | ---: | ---: |
| SJPP–Santiago | `Caminho_Frances_Etapas_SJPP_Hoteis.xlsx`, aba `Caminho Francês - SJPP`, linhas 2–35 | 34 | 777,7 km | 102 |
| Lisboa–Santiago | `caminho portugues etapas desde Lisboa e exemplo de hoteis (1).xlsx`, aba `fazer uma tabela com os pontos `, linhas 2–27 | 26 | 611,4 km | 78 |

O espaço final do nome da aba de Lisboa, os nomes dos hotéis, as cidades, as categorias, a altimetria e a dificuldade foram preservados. Os 180 registros são **sugestões por etapa e categoria**, não necessariamente 180 estabelecimentos distintos. Nomes repetidos não foram eliminados. Cada sugestão mantém ID estável, rota e etapa de origem, cidade de destino, documento, aba, linha e SHA-256 declarado no JSON. Os hashes declarados das planilhas são `e1f9f0dcb7a9d3dd216233a7494cf3a644618336181eb062bf82829d66a9d0dd` (SJPP) e `7c5be59c6051d43d87a33fbc030c1f278297abbf15e027e24181fd59e62b7129` (Lisboa); não foram recalculados dos arquivos XLSX originais, que continuam ausentes.

As datas de emissão das planilhas são desconhecidas: `sourceReferenceDate` e `documentDate` ficam nulos. `importedAt=2026-11-14` registra apenas a importação. As planilhas originais e o PDF comercial não foram conferidos diretamente nesta entrega; os dados vêm do JSON e do pedido, que concordam entre si.

## Categorias e consulta

A estrutura do PR #4 foi reutilizada e estendida. Os schemas de hospedagem foram isolados em `accommodation-schema.ts` para permitir carregar os dados sem dependências circulares; as exportações do catálogo foram mantidas. Os nomes não sofrem trim ou normalização; campos vazios ou contendo somente espaços são rejeitados. O status de todas as sugestões importadas é **Sugestão não verificada**.

| Categoria original em SJPP | Categoria original em Lisboa | Categoria comercial proposta |
| --- | --- | --- |
| `1. Superior (Ótima/Premium)` | `1. Sugestão Ótima (Premium/Boutique)` | Superior |
| `2. Standard (Boa/Conforto)` | `2. Sugestão Boa (Conforto)` | Standard |
| `3. Econômico (Alternativa/Suíte)` | `3. Sugestão Boa/Alternativa (Suíte)` | Econômico |

As seis correspondências são propostas do insumo e exigem revisão do grupo, especialmente a terceira coluna. Cada linha apresenta ambas as classificações. Não há preço, vagas, contato, coordenadas ou vínculo comercial para os hotéis.

O painel **Hospedagens de referência**, dentro de **Catálogo e orçamento**, acompanha a partida selecionada e permite filtrar por categoria e etapa. Esses filtros não modificam categoria, custos manuais, confirmação ou resultado do orçamento. A tabela mantém paginação e rolagem interna em telas pequenas. A seleção de outra partida reinicia os filtros de sugestões; o comportamento do formulário comercial permanece o da Implementação 01.

## Referências e pacotes operacionais

SJPP e Lisboa têm sequências `spreadsheet-reference`, exibidas em painel próprio com suas somas. Não receberam dias de pacote, chegada, transportes ou passeios inferidos. Seus cadastros operacionais específicos continuam pendentes. A tabela comercial não transforma 34 etapas em 39 dias de roteiro operacional; Lisboa continua sem tarifa ou orçamento comercial disponível.

Astorga e Sarria usam associações documentais separadas, sem alterar os registros dos PDFs nem duplicar as sugestões importadas. Para reutilizar uma sugestão, início e destino da etapa precisam coincidir após normalização exclusivamente de acentos, caixa e espaços externos, além de distância idêntica em metros. Ambiguidade ou ausência impede a associação. Não há correspondência aproximada nem associação somente pela cidade de destino.

| Pacote operacional | Etapa operacional → etapa na planilha SJPP | Sugestões vinculadas |
| --- | --- | ---: |
| Astorga | 1→23, 2→24, 3→25, 7→29, 8→30 | 15 |
| Sarria | 1→30 | 3 |

As demais etapas ficam pendentes de validação textual do grupo. Exemplos: `Vega Valcarcer` / `Vega de Valcarce`, `Cebreiro` / `O Cebreiro`, `Palas de Reis` / `Palas de Rei`, `Pedrouzo` / `O Pedrouzo` e `Santiago Compostela` / `Santiago de Compostela`. Embora haja trechos com mesma posição e distância nas sequências, não foram criadas equivalências adicionais entre nomes distintos. As 102 sugestões completas de SJPP continuam consultáveis na respectiva referência.

Lisboa–Santiago **não** foi associada automaticamente a Porto Central ou Porto Costa; os extremos, a divisão de etapas e as distâncias diferem. Tui/Valença permanece com roteiro específico e hospedagens vinculadas pendentes. A linha comercial `VALENÇA | TUÍ | BAIONA` é preservada no JSON e não cria nova partida Baiona.

## Comparação comercial de 2027

`commercial-itineraries.ts` obtém as métricas do JSON: fonte original identificada como `Valores_Roteiros_Autoguiados_2027.pdf`, página 1, de **10/11/2026**. A interface deixa explícito que se trata da transcrição documental recebida. `compareItineraries` recebe a referência da partida correspondente por padrão, preservando a possibilidade de comparar referências explícitas e de registrar dados ausentes como pendentes.

| Percurso | Dias operacional / comercial | Etapas operacional / comercial | Km operacional / comercial |
| --- | --- | --- | --- |
| Astorga | 18 / 17 | 12 / 12 | 257,6 / 263 |
| Sarria | 11 / 10 | 5 / 5 | 114,4 / 118 |
| Porto Central | 18 / 17 | 12 / 12 | 231,4 / 250 |
| Porto Costa | 18 / 17 | 12 / 12 | 256,2 / 270 |
| SJPP | pacote operacional pendente / 39 | planilha de referência 34 / 32 | planilha de referência 777,7 / 785 |
| Tui/Valença/Baiona | pendente / 11 | pendente / 6 | pendente / 122 |
| Lisboa | não informado | referência de 26 etapas; pacote não informado | referência de 611,4 km; pacote não informado |

Os quatro pacotes operacionais produzem dois avisos cada: dias e quilômetros divergem; etapas coincidem. SJPP apresenta avisos de etapas e quilômetros entre planilha de referência e comercial, sem comparar ou inferir dias da planilha. Divergências são avisos documentais para decisão do grupo, não erros do cálculo. A divergência interna do perfil Porto Costa (261,9 km) frente à tabela operacional (256,2 km), registrada na entrega 02, permanece visível e sem correção.

Os 24 preços do JSON foram conferidos contra o catálogo do PR #4 e coincidem. Não há sobrescrita automática. Permanecem EUR, valores por pessoa, meses maio/junho/setembro/outubro de 2027, tarifas Econômico ausentes e Lisboa sem preço. `quote.ts`, a exportação do orçamento, a base sintética em BRL, dashboards, contratos e migrations FastAPI não foram alterados. Nenhuma dependência foi adicionada. O JSON é carregado com o módulo comercial sob demanda, sem chamada de rede ou API externa.

## Validação

Testes em `documentary-hospitality.test.ts` cobrem cópia integral/hash, 60 etapas, preservação das 180 sugestões, categorias, datas ausentes, origem, rejeição de dados malformados, correspondência conservadora, preços e separação das referências. `commercial-itineraries.test.ts` cobre as seis métricas comerciais, diferenças sem mutação e dados ausentes. Os testes operacionais anteriores continuam verificando suas somas; cenários sem referência comercial usam explicitamente uma referência nula. Os testes comerciais continuam validando cálculo em centavos, custos, categorias, datas e exportação.

Os testes de interface acrescentados verificam ambas as planilhas, categorias/etapas, nomes/status/fontes, orçamento preservado, avisos, estados vazios, acessibilidade e responsividade em desktop/celular. Comandos: `npm test`, `npm run typecheck`, `npm run build`, `npm run data:validate`, `npm run test:e2e -- --reporter=list --output=artifacts/hospitality03/e2e-results` e testes de backend em PostgreSQL temporário isolado. Resultados finais serão registrados após concluir as suítes.

## Limitações

Sem reservas, consulta de disponibilidade, Google Maps, Booking.com, scraping, geolocalização, novas previsões ou novos modelos de IA. As sugestões são conteúdo documental para demonstração acadêmica, não hotéis contratados ou parceiros. A validação das categorias, das grafias divergentes e das diferenças entre versões dos roteiros pertence ao grupo. Os originais das planilhas e do PDF comercial permanecem pendentes de conferência direta.
