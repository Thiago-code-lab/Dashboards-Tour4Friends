# T4F Performance

Dashboard da Tour4Friends para o Projeto Integrador V da Fatec Ipiranga. React, TypeScript, Vite e Tailwind; demonstração estática com as 17 tabelas do SQL operacional 2027 e do XLSX histórico 2026, em EUR. Dados demonstrativos, sem disponibilidade comercial em tempo real.

## Navegação atual

O **Gerador de orçamento** aparece separado dos cinco painéis.

| Página | Recursos |
| --- | --- |
| Visão geral | Quatro KPIs: reservas confirmadas, viajantes atendidos, saídas e ocupação. Mapa, demanda, ranking, insights comerciais, exportação CSV e aviso único de capacidade. |
| Demanda e previsões | Histórico, quatro modelos quando elegíveis, limites da amostra, validação temporal, sazonalidade, cancelamentos e simulador de capacidade. |
| Reservas e comercial | Funil, conversão, canais, pipeline, busca, paginação, exportação e importação atômica CSV. |
| Roteiros | Mapa reutilizado, tabela com Roteiro, Saídas, Viajantes, Receita Contratada e Custo; demanda e percurso. |
| Hospedagem | Consulta de data, viajantes, quartos e categoria; plano por noite, capacidade estrutural e lista de hotéis para contactar. |
| Gerador de orçamento | Busca de cliente, preenchimento pela reserva ou lead cadastrado, tarifas da base, custos manuais e PDF preliminar. |

As antigas páginas de Operações, Experiência, Financeiro, Relatório e Metodologia foram retiradas. Seus endereços apresentam página não encontrada. Não há sino, seletor de cenário/data ou painel de anomalias. As avaliações pós-viagem aparecem na subaba Clientes & Perfil, conforme o roteiro atualizado. Receita e custo permanecem na tabela de Roteiros e nos fluxos comerciais conforme a solicitação específica do roteiro.

## Executar

Requisitos: Node.js 22.12+ ou 24 e npm. A demonstração não exige backend ou credenciais.

```bash
npm ci
npm run dev
```

Abra a URL indicada pelo Vite, normalmente `http://127.0.0.1:5173/Dashboards-Tour4Friends/`. No PowerShell com scripts bloqueados, use `npm.cmd`.

```bash
npm test
npm run typecheck
npm run build
npm run test:e2e
```

O Playwright utiliza o build de produção em desktop e celular; Chrome local ou Chromium com `CI=true`. Para instalar o navegador da CI: `npx playwright install chromium`.

## Fontes e atualização

- `public/data/base-2027/`: CSVs relacionais de origem.
- `public/data/operacional-2027.json`: fonte padrão (20 clientes, 168 hotéis físicos, 62 cidades).
- `public/data/historica-2026.json`: fonte histórica (40 clientes, 160 hotéis físicos).
- `public/data/*.tables.json`: as 17 tabelas de cada fonte, com validação de PK/FK.
- `public/data/relational-2027.json`: fixture anterior para regressão.
- `public/data/capacidade_hoteleira_caminhos_santiago.xlsx`: notas de capacidade de cinco caminhos.
- `src/lib/hospitality/capacity-source.json`: planilha estruturada com referência de aba e linha.

```bash
pip install -r scripts/requirements-data.txt
python scripts/importar_bases_t4f.py --sql /caminho/tour4friends_completo_mysql.sql --xlsx /caminho/banco_dados_3fn_v5_tour4friends.xlsx
python scripts/import-hotel-capacity.py
```

Os dados antigos em `public/data/demo.json` permanecem como fixture para testes de regressão dos cálculos. Não são a fonte da interface atual. A base 2027 contém poucos meses e movimento esparso: o painel mostra quando não há histórico suficiente para estimativa ou avaliação independente. Não são fabricadas métricas de previsão.

O mapa Leaflet apresenta sete percursos dos Caminhos Francês e Português, com coordenadas aproximadas e conexões esquemáticas. Lisboa é referência documental sem etapas operacionais ou tarifas inventadas. O fundo usa OpenStreetMap; se a rede falhar, os percursos e a consulta por teclado continuam disponíveis. O limite por data/hotel é configurado em `LIMITED_CAPACITY_THRESHOLD`, em `src/lib/route-map.ts`.

## Hospedagem e integridade

A consulta calcula todas as noites pela data de início e dia da etapa. O último dia é retorno sem hospedagem: noites = duração menos um. Apenas parceiros relacionados ao roteiro e à cidade são sugeridos. Categorias visíveis: Premium, Conforto e Economica; a adaptação da categoria histórica ocorre na camada de integração.

As notas estruturais não representam inventário confirmado. `CAPACITY_POLICY`, em `src/lib/hospitality/capacity.ts`, define prioridade, ocupação e antecedência. Cidade crítica sem Premium recebe fallback Conforto explicitamente sinalizado. Pessoas, vagas-noite e quartos têm medidas separadas. O cálculo considera compromissos T4F na mesma data, inclusive entre roteiros; não conhece a ocupação por outros operadores.

Gerar a lista e copiar a solicitação de bloqueio prepara o contacto humano; não envia mensagens nem confirma reservas. O filtro de utilizações futuras começa desmarcado.

## Acessibilidade e exportação

Normal, Protanopia, Deuteranopia, Tritanopia, Acromatopsia e Alto contraste, com persistência local e menu fora do filtro de cores. Controles têm rótulos, foco e uso por teclado. Gráficos usam rótulos, traços e marcadores; tabelas permitem consultar e exportar dados sem depender de cor.

Em Visão geral, **Exportar indicadores** gera um relatório CSV do recorte. Reservas e demais tabelas possuem exportações próprias. O orçamento possui exportação PDF e CSV.

Para reimportar reservas, baixe **Baixar modelo com reservas do recorte**. O lote admite até 500 linhas/1 MB, usa IDs existentes e é validado antes de substituir a base em memória. Valores de quartos são inteiros; erros preservam a base anterior. A atualização do navegador restaura o snapshot.

## Pendências de fonte externa

O modelo visual oficial do orçamento e as respostas originais do formulário de preferências não estão no projeto. O PDF atual identifica seu caráter preliminar. O preenchimento utiliza a reserva mais recente ou o lead do cliente e informa essa origem. A adequação estrita ao modelo da empresa depende do fornecimento desses arquivos.

Lisboa e categoria Econômico não têm tarifas na base; datas fora das temporadas cadastradas não recebem preço inventado.

## Evidências e documento acadêmico

```bash
npm run preview -- --port 4175
```

Com o preview em execução, em outro terminal:

```bash
npm run qa:audit
npm run delivery:data
python -m pip install -r scripts/requirements-delivery.txt
python scripts/build-academic-report.py
```

A auditoria percorre seis páginas em seis resoluções e gera capturas e resultados em `artifacts/qa-final/`. O PDF atualizado tem seis páginas, utiliza o snapshot 2027 e capturas reais. Saída: `output/pdf/T4F-Performance-Projeto-Integrador-V-Entrega.pdf`. Renderize e confira as páginas antes de entregar.

[Conferência dos ajustes](docs/ajustes-pi-v.md) · [Apresentação atual](docs/roteiro-apresentacao-final.md) · [Arquitetura](docs/architecture.md).

## Publicação e laboratório

O build mantém `/Dashboards-Tour4Friends/` e HashRouter. O workflow testa frontend e backend antes de publicar após push na main; este trabalho local não realiza commit, push ou deployment. [Instruções de publicação](docs/deployment.md).

O laboratório FastAPI/PostgreSQL é opcional e mantém contratos históricos internos. A API deve fornecer o contrato relacional 2027 em EUR para a interface atual; snapshots antigos em BRL são rejeitados. [Backend](backend/README.md) · [Autenticação](docs/authentication.md) · [Segurança](docs/security.md).

Os testes conectados verificam a API histórica separadamente e exigem PostgreSQL descartável; a interface atual usa o snapshot relacional. A indisponibilidade local desse banco está registrada na conferência dos ajustes.

Relatórios de entregas anteriores são históricos e não comprovam a validação da interface atual. As quantidades e resultados recentes devem ser consultados nos artefatos produzidos nesta revisão.

## Integrantes

- Daniel Fernando dos Santos
- Lucas Antonio Evangelista dos Santos
- Pablo Roberto da Silva Costa
- Thiago Cardoso Davi
- William Nunes Vilany


## Ajustes PI V (4)

O seletor troca as fontes sem misturar IDs. A importação XLSX valida as 17 abas, chaves e datas antes de substituir os dados em memória; arquivo inválido conserva a fonte anterior. Preferências são separadas por base. Os filtros de roteiro, modalidade, categoria, período, cidade, faixa etária, sexo e UF operam em interseção.

A cópia `data/banco_dados_3fn_v5_tour4friends_corrigido.xlsx` corrige o Francês SJPP para 42 dias e 34 etapas de caminhada, conciliando as 41 noites já cadastradas sem alterar datas ou IDs. O arquivo original permanece intacto; a auditoria está no `.correcoes.json` correspondente.

A visão geral inclui perfil e preferências; Reservas inclui Clientes & Perfil, pagamentos apenas dos titulares e avaliações; o mapa lista viajantes por cidade; Hospedagens inclui todos os 168 parceiros, inclusive os 10 sem vínculo com roteiro e os sem utilização. Ocupação em quartos soma todos os roteiros da mesma hospedagem/data; ausência de uso não confirma disponibilidade comercial.

### Pesquisa de hotéis reais: entrega parcial

Os arquivos `data/alojamentos_reais_*` têm 356 estabelecimentos com fonte oficial individual ou registro oficial identificável. Não contêm nomes inventados para completar cotas. A planilha e `data/alojamentos_reais_cobertura.json` mostram **41 de 62 cidades abaixo da meta**. Ainda faltam a pesquisa de cidades sem cobertura, vários sites/contatos, confirmação de banheiro/café da manhã e distância ao traçado. Quartos estimados por vagas/2 são identificados; não são capacidade confirmada.

Os snapshots em `data/sources/` permitem reproduzir XLSX, CSV UTF-8 com BOM e SQL sem rede:

```bash
python scripts/gerar_base_alojamentos_reais.py
```

Para atualizar os registros oficiais espanhóis e portugueses:

```bash
python scripts/fontes_alojamentos.py
python scripts/coletar_alojamentos_rnet.py
python scripts/gerar_base_alojamentos_reais.py
```

Fontes: [REAT Galicia](https://aei.turismo.gal/es/directorio-alojamientos), [Castilla y León](https://datosabiertos.jcyl.es/web/jcyl/risp/es/turismo/alojamientos_hoteleros/1284211831639.csv) e [RNET Portugal](https://rnt.turismodeportugal.pt/RNT/Pesquisa_ET.aspx). Os emails do REAT não são coletados porque a fonte proíbe seu uso comercial. A categoria operacional por estrelas não comprova serviços adicionais.

O SQL é aditivo e idempotente, mantém as FKs ativas e usa códigos a partir de PAR-1001. Não apaga parceiros nem remapeia hospedagens históricas para hotéis reais sem correspondência validada. A pesquisa permanece separada dos dados simulados dos painéis. A substituição integral dos SIM continua pendente dessa validação.
