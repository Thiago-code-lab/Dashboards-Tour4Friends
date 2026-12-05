import { useState } from 'react';
import { Database, ShieldCheck } from 'lucide-react';
import { useApp } from '../app/context';
import { SourcePicker } from './source-picker';
export function ConnectionBar() {
  const { data } = useApp();
  const year = data?.metadata.datasetId?.includes('2026') ? '2026' : data?.metadata.referenceDate.slice(0, 4) ?? '';
  const missingLisbonStages = !data?.routeNights?.some((night) => night.routeId === 'ROT-004');
  return (
    <div className="connection-area no-print">
      <div className="connection-bar demo">
        <span><Database size={16} /><strong>Base relacional {year} · EUR</strong></span>
        <span>Dados simulados · fonte única dos painéis</span>
      </div>
      <SourcePicker />
      <details className="base-sources">
        <summary>Fontes e limites desta base</summary>
        <p>Exportação relacional fornecida pela Tour4Friends. Valores em euros, sem conversão do histórico em reais.
          Capacidade contratada é medida por saída, data e cidade; quartos cadastrados não equivalem a leitos disponíveis.
          Previsões dependem da quantidade de meses completos e podem ficar indisponíveis por histórico insuficiente.</p>
        <p>“Fechou” nos contatos registra o contrato comercial; uma reserva pode continuar pendente ou ser cancelada.
          As vendas contam apenas reservas confirmadas. {missingLisbonStages && 'Lisboa tem duração e etapas operacionais pendentes.'}</p>
        {!data?.metadata.datasetId?.startsWith('importada-') && <a className="text-link" href={`${import.meta.env.BASE_URL}data/${data?.metadata.datasetId ?? 'operacional-2027'}.json`} download>Baixar base dos painéis (JSON)</a>}
      </details>
    </div>
  );
}
export function LoginPanel() {
  const { login, chooseDemo, apiConfigured } = useApp();
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [error, setError] = useState('');
  const [busy, setBusy] = useState(false);
  return (
    <section className="login-panel">
      <ShieldCheck size={32} />
      <p className="eyebrow">LABORATÓRIO COM PERSISTÊNCIA</p>
      <h1>Entre no ambiente conectado</h1>
      <p>
        Reservas, capacidade, custos e revisões compartilhados no PostgreSQL. Os dados continuam
        sintéticos.
      </p>
      {!apiConfigured ? (
        <div className="notice" role="alert">
          A API não está configurada neste build. A demonstração continua disponível.
        </div>
      ) : (
        <form
          onSubmit={async (e) => {
            e.preventDefault();
            setBusy(true);
            setError('');
            try {
              await login(email, password);
              setPassword('');
            } catch (err) {
              setError(err instanceof Error ? err.message : 'Falha de autenticação.');
            } finally {
              setBusy(false);
            }
          }}
        >
          <label>
            E-mail
            <input
              autoComplete="username"
              type="email"
              aria-label="E-mail de acesso"
              required
              value={email}
              onChange={(e) => setEmail(e.target.value)}
            />
          </label>
          <label>
            Senha
            <input
              autoComplete="current-password"
              type="password"
              aria-label="Senha de acesso"
              maxLength={128}
              required
              value={password}
              onChange={(e) => setPassword(e.target.value)}
            />
          </label>
          {error && (
            <div role="alert" className="notice error-notice">
              {error}
            </div>
          )}
          <button className="button primary" disabled={busy} type="submit">
            {busy ? 'Entrando…' : 'Entrar'}
          </button>
        </form>
      )}
      <button className="text-link" onClick={chooseDemo}>
        Voltar ao modo demonstração
      </button>
      <small>A sessão fica somente em memória. Após atualizar a página, entre novamente.</small>
    </section>
  );
}
