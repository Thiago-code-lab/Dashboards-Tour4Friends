import { Database, Layers, ShieldCheck, TrendingUp } from 'lucide-react';
import { useAnalysis } from '../app/context';
import { PageHeading } from '../components/layout';
import { Badge, Panel } from '../components/ui';
import { dateLabel, number } from '../lib/format';
import { MEMBERS } from '../lib/project';

export default function Methodology() {
  const { data } = useAnalysis();
  return (
    <>
      <PageHeading
        eyebrow="PROJETO INTEGRADOR V"
        title="Sobre e metodologia"
        description="O que os números representam, como são calculados e até onde permitem concluir."
      />
      <div className="project-intro">
        <span className="project-icon">
          <Layers size={32} />
        </span>
        <div>
          <Badge tone="blue">Fatec Ipiranga “Pastor Enéas Tognini”</Badge>
          <h2>T4F Performance</h2>
          <p>
            Uma plataforma de análise de desempenho corporativo para centralizar a visão comercial,
            financeira e operacional de uma pequena agência de turismo.
          </p>
        </div>
      </div>
      <div className="two-column">
        <Panel title="O problema e a decisão" subtitle="Informação organizada para planejar melhor">
          <p className="panel-prose">
            Planilhas, formulários e sistemas dispersos dificultam a leitura conjunta de demanda,
            reservas e disponibilidade negociada com hospedagens parceiras. A plataforma reúne essas
            dimensões para ajudar o gestor a priorizar confirmações, planejar vagas, comparar
            roteiros e acompanhar a experiência dos viajantes.
          </p>
          <p className="panel-prose">
            Os gráficos respondem a perguntas de gestão. Os insights são regras determinísticas
            sobre resultados calculados. Não utilizamos um modelo de linguagem para escrever
            conclusões.
          </p>
        </Panel>
        <Panel title="Quem desenvolve" subtitle="Projeto Integrador V · Big Data para Negócios">
          <ul className="members-list">
            {MEMBERS.map((m, i) => (
              <li key={m}>
                <span>{String(i + 1).padStart(2, '0')}</span>
                {m}
              </li>
            ))}
          </ul>
        </Panel>
      </div>
      <Panel
        title="Uma base demonstrativa, de ponta a ponta"
        subtitle={
          data.metadata.profile === 'relational_2027'
            ? 'Fonte: 17 tabelas CSV da base relacional 2027 · registros fictícios'
            : 'Fonte: gerador sintético · nenhum registro operacional foi importado'
        }
      >
        <div className="metadata-grid">
          <div>
            <Database size={19} />
            <span>Versão</span>
            <strong>{data.metadata.version}</strong>
          </div>
          <div>
            <ShieldCheck size={19} />
            <span>Classificação</span>
            <strong>{data.metadata.source_type}</strong>
          </div>
          <div>
            <TrendingUp size={19} />
            <span>Corte histórico</span>
            <strong>{dateLabel(data.metadata.historyEnd)}</strong>
          </div>
          <div>
            <Layers size={19} />
            <span>Seed / referência</span>
            <strong>
              {data.metadata.seed} · {dateLabel(data.metadata.referenceDate)}
            </strong>
          </div>
        </div>
        <div className="record-counts">
          {Object.entries(data)
            .filter(([, value]) => Array.isArray(value))
            .map(([key, value]) => (
              <span key={key}>
                <strong>{number((value as unknown[]).length)}</strong> {key}
              </span>
            ))}
        </div>
        <p className="panel-note">
          {data.metadata.profile === 'relational_2027'
            ? 'Snapshot reproduzível das tabelas CSV fornecidas, com tarifas documentais em EUR e movimentos fictícios. Lisboa permanece incompleta. O site lê esse snapshot; não está conectado ao MySQL.'
            : 'Geração reproduzível em Python, apenas biblioteca padrão. Nomes de roteiros são referência histórica de catálogo; etapas e valores são ilustrativos. Nenhum preço, data de saída ou parceiro representa uma oferta atual.'}
        </p>
      </Panel>
      {data.metadata.notes && (
        <Panel title="Fontes e limites da base selecionada">
          <ul className="list-disc space-y-3 pl-5">
            {data.metadata.notes.map((note) => (
              <li key={note}>{note}</li>
            ))}
          </ul>
        </Panel>
      )}
      <div className="two-column">
        <Panel title="Definições que mantêm a análise consistente">
          <dl className="definition-list">
            <dt>Receita contratada</dt>
            <dd>
              Soma do valor das reservas confirmadas, uma vez por reserva. Canceladas e pendentes
              não entram.
            </dd>
            <dt>Receita realizada gerencial</dt>
            <dd>
              Parcela contratada de viagens concluídas até a referência. Pagamentos são recebimentos
              e não devem ser adicionados à receita.
            </dd>
            <dt>Ticket médio</dt>
            <dd>
              Receita contratada ÷ reservas confirmadas, independentemente do número de viajantes.
            </dd>
            <dt>Margem de contribuição</dt>
            <dd>
              (Receita contratada − custo operacional) ÷ receita contratada × 100. Sem custos fixos
              e tributos.
            </dd>
            <dt>Ocupação</dt>
            <dd>
              Vagas comprometidas ÷ vagas contratadas nos mesmos slots de data, saída, etapa e
              categoria. Agregado em vagas-noite.
            </dd>
            <dt>NPS</dt>
            <dd>
              100 × (promotores 9–10 − detratores 0–6) ÷ respostas. Notas 7–8 são neutras. Sem
              respostas, mostramos “—”.
            </dd>
            <dt>Conversão</dt>
            <dd>
              Leads criados no período com reserva confirmada vinculada ÷ total da coorte de leads.
              Não mistura contatos sem vínculo.
            </dd>
            <dt>Cancelamento</dt>
            <dd>
              Reservas canceladas ÷ total de reservas do recorte. Denominador zero nunca produz
              percentual.
            </dd>
          </dl>
        </Panel>
        <Panel title="Previsão, com validação e limites">
          <dl className="definition-list">
            <dt>Quatro candidatos leves</dt>
            <dd>
              Baseline sazonal ingênuo repete o mesmo mês do ano anterior. Ridge usa tendência
              temporal e dois pares de seno/cosseno com período anual, λ=4 fixo e intercepto sem
              penalização. Média ponderada recursiva usa pesos 1, 2 e 3; tendência amortecida usa
              α=0,4, β=0,2 e φ=0,85 fixos, sem ajuste no teste.
            </dd>
            <dt>Separação temporal</dt>
            <dd>
              Com pelo menos 24 meses, seis são reservados antes da seleção. Origens expansivas
              anteriores com treino mínimo de 12 meses comparam os candidatos nos mesmos alvos, para
              horizontes 1, 3 e 6. Ridge exige oito meses não nulos e variabilidade; recortes
              esparsos não o forçam.
            </dd>
            <dt>Seleção e ajuste final</dt>
            <dd>
              Seleção pelo MAE de validação a três meses, mínimo de quatro origens. Métodos a até 1%
              do menor erro favorecem o mais simples: sazonal, média ponderada, amortecida, Ridge. O
              teste final não seleciona nem ajusta parâmetros. Só depois o modelo usa todo o
              histórico para projetar.
            </dd>
            <dt>MAE e RMSE</dt>
            <dd>
              MAE é o erro absoluto médio em viajantes por mês. RMSE é a raiz da média dos erros
              quadráticos, dando mais peso a erros grandes. Viés = previsto menos observado. WAPE
              divide erro absoluto total por demanda observada positiva.
            </dd>
            <dt>Amostra insuficiente</dt>
            <dd>
              Sem condições para comparar modelos, usamos média ponderada dos últimos 3 meses. Menos
              de 6 meses ou 3 meses não nulos não produz previsão.
            </dd>
            <dt>Simulação</dt>
            <dd>
              Ajustar a demanda em ±30% multiplica a projeção e recalcula vagas. Não treina um novo
              modelo e não cria uma previsão validada adicional.
            </dd>
            <dt>Incerteza</dt>
            <dd>
              Quantis 10/90 de resíduos fora da amostra por passo, mínimo de oito erros. Faixas
              exploratórias, sem promessa de cobertura nominal. O teste final mede cobertura sem
              recalibrar a faixa. Acima de seis meses não há faixa. Estatísticas e anomalias são
              descritas no laboratório em Demanda.
            </dd>
          </dl>
        </Panel>
      </div>
      <Panel title="Arquitetura e qualidade" subtitle="Um site estático, sem servidor obrigatório">
        <div className="architecture-flow">
          <span>Python · seed 42</span>
          <b>→</b>
          <span>JSON versionado</span>
          <b>→</b>
          <span>Zod + integridade</span>
          <b>→</b>
          <span>Funções analíticas</span>
          <b>→</b>
          <span>React + Recharts</span>
        </div>
        <p className="panel-prose">
          React, TypeScript, Vite, Tailwind CSS, Recharts, Lucide, React Router, Zod e Vitest.
          HashRouter mantém a navegação compatível com GitHub Pages. O repositório de dados expõe
          uma interface assíncrona com dois adaptadores: JSON no modo demonstração e API FastAPI
          autenticada no laboratório conectado, persistindo os mesmos dados sintéticos em
          PostgreSQL. As regras de cálculo e o Ridge continuam no navegador; KPIs também são
          calculados no backend e testados por paridade.
        </p>
        <p className="panel-prose">
          A base é validada antes de entrar na aplicação: chaves únicas, referências existentes,
          datas ISO, status permitidos, preços e quantidades não negativos, coerência de pagamentos,
          avaliações após viagens e notas de 0 a 10. Importações são atômicas: ficam em memória na
          demonstração e são persistidas por lote autenticado no laboratório. Exportações CSV
          neutralizam fórmulas.
        </p>
        <p className="panel-prose">
          Filtros são aplicados por data da viagem; leads usam a data de contato. Previsões usam
          apenas meses completos dentro do filtro e até {dateLabel(data.metadata.historyEnd)}.
          Custos por categoria são estimados por rateio da receita da mesma saída. Preferências e
          estados dos alertas ficam no navegador na demonstração; revisões de alertas são
          persistidas com responsável e data no laboratório.
        </p>
      </Panel>
      <div className="two-column">
        <Panel title="Limitações e evolução">
          <p className="panel-prose">
            Cenário acadêmico, sem conexão com sistemas operacionais da empresa e sem envio de
            mensagens. O laboratório opcional possui autenticação e permissões no servidor; o Pages
            padrão continua independente da API. Feedbacks não constituem amostra representativa.
            Não há taxas de câmbio, conciliação contábil ou controle de estornos.
          </p>
          <p className="panel-prose">
            A API autenticada, as permissões e a avaliação em múltiplas janelas já estão
            implementadas. Próximos passos: homologar dados e processos com a agência, publicar a
            API com HTTPS mediante aprovação, apurar custos por categoria e avaliar previsões em
            novos meses. A faixa atual é exploratória. Nenhuma correlação da simulação permite
            concluir causalidade.
          </p>
        </Panel>
        <Panel title="Referências de arquitetura e catálogo">
          <p className="panel-prose">
            Foram consultados apenas documentação e código dos repositórios anteriores. O Data Lake
            orientou as relações entre contatos, leads, reservas, roteiros e saídas. O DW anterior
            orientou a separação entre fatos e dimensões. O KNN histórico é de recomendação e não
            foi reutilizado para previsão temporal.
          </p>
          <div className="reference-links">
            <a
              href="https://github.com/Thiago-code-lab/tour4friends-datalake/blob/main/docs/domain-model.md"
              target="_blank"
              rel="noreferrer"
            >
              Modelo de domínio · Data Lake ↗
            </a>
            <a
              href="https://github.com/Thiago-code-lab/tour4friends-datalake/blob/main/docs/routes-catalog.md"
              target="_blank"
              rel="noreferrer"
            >
              Catálogo histórico de roteiros ↗
            </a>
            <a
              href="https://github.com/Thiago-code-lab/tour4friends-analytics"
              target="_blank"
              rel="noreferrer"
            >
              Arquitetura do Data Warehouse ↗
            </a>
          </div>
        </Panel>
      </div>
    </>
  );
}
