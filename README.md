<picture>
  <source media="(max-width: 600px)" srcset="docs/images/abertura-celular.svg">
  <img src="docs/images/abertura.svg" width="100%" alt="Mapa dos Caminhos Francês e Português até Santiago de Compostela, com 35 pontos, um por viajante da base simulada.">
</picture>

# T4F Performance

Painel de BI da Tour4Friends, agência que leva viajantes aos Caminhos de Santiago. Reúne reservas, demanda, roteiros e hospedagem, e monta orçamentos. É o Projeto Integrador V da Fatec Ipiranga.

**[Abrir o painel](https://thiago-code-lab.github.io/Dashboards-Tour4Friends/)**, direto no navegador e sem login. Para um resumo, veja a [página do projeto](https://thiago-code-lab.github.io/Dashboards-Tour4Friends/projeto/).

Os dados são simulados: 20 clientes, 168 hotéis e 62 cidades, com valores em euro. Nada ali é disponibilidade real.

## O que dá para fazer

<picture>
  <source media="(max-width: 600px)" srcset="docs/images/dados-celular.svg">
  <img src="docs/images/dados.svg" width="100%" alt="17 tabelas passam pela conferência de chaves e alimentam as 6 telas do painel.">
</picture>

| Tela | Responde |
| --- | --- |
| Visão geral | Quantas reservas, viajantes e saídas existem e qual é a ocupação |
| Demanda e previsões | Como a procura varia no ano e quando há histórico suficiente para prever |
| Reservas e comercial | Onde os interessados param entre o primeiro contato e a reserva |
| Roteiros | Quanto cada percurso vende, custa e por onde passa |
| Hospedagem | Que hotéis contatar em cada noite, por data, categoria e número de pessoas |
| Gerador de orçamento | Quanto custa a viagem de um cliente, com PDF preliminar |

O painel tem modos para protanopia, deuteranopia, tritanopia e acromatopsia, além de alto contraste e uso por teclado.

## Rodar no seu computador

Você precisa do Node.js 22.12 ou superior. Não há banco nem credencial para configurar.

```bash
git clone https://github.com/Thiago-code-lab/Dashboards-Tour4Friends.git
cd Dashboards-Tour4Friends
npm ci
npm run dev
```

Abra o endereço que aparecer no terminal, normalmente `http://127.0.0.1:5173/Dashboards-Tour4Friends/`.

| Comando | Para quê |
| --- | --- |
| `npm test` | Testes das regras e dos cálculos |
| `npm run typecheck` | Conferência de tipos |
| `npm run build` | Versão de produção |
| `npm run test:e2e` | Testes no navegador, em desktop e celular |

## Como foi feito

React 19, TypeScript, Vite e Tailwind na interface, Leaflet no mapa e Recharts nos gráficos. As 17 tabelas são validadas antes de chegar às telas, e o GitHub Actions testa tudo antes de publicar.

Há também um laboratório opcional com [FastAPI e PostgreSQL](backend/README.md).

<details>
<summary>Limites que vale conhecer</summary>

- A base de 2027 tem poucos meses. Quando falta histórico, o painel avisa em vez de inventar uma previsão.
- As coordenadas do mapa são aproximadas e as linhas entre cidades são esquemáticas.
- Lisboa aparece como referência, sem etapas nem tarifas.
- O PDF de orçamento é preliminar, porque o modelo oficial da empresa não foi fornecido.
- Uma pesquisa separada reuniu 356 hospedagens reais com fonte oficial. Ainda faltam opções em 41 das 62 cidades, e ela não alimenta os painéis.

</details>

## Documentação

- [Guia técnico](docs/guia-tecnico.md): fontes de dados, importação, hospedagem, acessibilidade e entrega acadêmica
- [Arquitetura](docs/architecture.md)
- [Publicação](docs/deployment.md)
- [Segurança](docs/security.md) e [autenticação](docs/authentication.md)

## Equipe

- Daniel Fernando dos Santos
- Lucas Antonio Evangelista dos Santos
- Pablo Roberto da Silva Costa
- Thiago Cardoso Davi
- William Nunes Vilany
