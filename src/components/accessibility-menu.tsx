import { useEffect, useRef, useState } from 'react';
import { createPortal } from 'react-dom';
import { Accessibility } from 'lucide-react';

const modes = [
  ['normal', 'Normal'],
  ['protanopia', 'Protanopia'],
  ['deuteranopia', 'Deuteranopia'],
  ['tritanopia', 'Tritanopia'],
  ['achromatopsia', 'Acromatopsia'],
  ['contrast', 'Alto contraste'],
] as const;
type VisionMode = (typeof modes)[number][0];
const storageKey = 't4f-accessibility-v1';
function savedMode(): VisionMode {
  try {
    const value = localStorage.getItem(storageKey);
    return modes.find(([mode]) => mode === value)?.[0] ?? 'normal';
  } catch {
    return 'normal';
  }
}

export function AccessibilityMenu() {
  const [mode, setMode] = useState<VisionMode>(savedMode);
  const [open, setOpen] = useState(false);
  const [error, setError] = useState('');
  const trigger = useRef<HTMLButtonElement>(null);
  const panel = useRef<HTMLDivElement>(null);
  useEffect(() => {
    document.documentElement.dataset.vision = mode;
    try {
      localStorage.setItem(storageKey, mode);
      setError('');
    } catch {
      setError('Preferência aplicada nesta sessão; o navegador não permitiu salvá-la.');
    }
  }, [mode]);
  useEffect(() => {
    if (!open) return;
    panel.current?.querySelector<HTMLInputElement>('input:checked')?.focus();
    const close = (event: PointerEvent) => {
      if (
        !panel.current?.contains(event.target as Node) &&
        !trigger.current?.contains(event.target as Node)
      )
        setOpen(false);
    };
    document.addEventListener('pointerdown', close);
    return () => document.removeEventListener('pointerdown', close);
  }, [open]);
  return (
    <>
      <button
        ref={trigger}
        type="button"
        className="button small"
        aria-label="Acessibilidade"
        aria-expanded={open}
        aria-haspopup="dialog"
        aria-controls="accessibility-options"
        onClick={() => setOpen(!open)}
      >
        <Accessibility size={18} />
        <span>Acessibilidade</span>
      </button>
      {createPortal(
        <>
          <svg className="vision-filters" aria-hidden="true" width="0" height="0">
            <defs>
              <filter id="vision-protanopia" colorInterpolationFilters="sRGB">
                <feColorMatrix
                  type="matrix"
                  values=".567 .433 0 0 0 .558 .442 0 0 0 0 .242 .758 0 0 0 0 0 1 0"
                />
              </filter>
              <filter id="vision-deuteranopia" colorInterpolationFilters="sRGB">
                <feColorMatrix
                  type="matrix"
                  values=".625 .375 0 0 0 .7 .3 0 0 0 0 .3 .7 0 0 0 0 0 1 0"
                />
              </filter>
              <filter id="vision-tritanopia" colorInterpolationFilters="sRGB">
                <feColorMatrix
                  type="matrix"
                  values=".95 .05 0 0 0 0 .433 .567 0 0 0 .475 .525 0 0 0 0 0 1 0"
                />
              </filter>
              <filter id="vision-achromatopsia" colorInterpolationFilters="sRGB">
                <feColorMatrix type="saturate" values="0" />
              </filter>
            </defs>
          </svg>
          {open && (
            <div
              id="accessibility-options"
              ref={panel}
              className="accessibility-panel"
              role="dialog"
              aria-label="Opções de acessibilidade"
              onKeyDown={(event) => {
                if (event.key === 'Escape') {
                  setOpen(false);
                  trigger.current?.focus();
                }
              }}
            >
              <fieldset>
                <legend>Modo de visualização</legend>
                {modes.map(([value, label]) => (
                  <label key={value}>
                    <input
                      type="radio"
                      name="vision-mode"
                      value={value}
                      checked={mode === value}
                      onChange={() => setMode(value)}
                      onKeyDown={(event) => {
                        if (event.key === 'Enter') {
                          event.preventDefault();
                          setMode(value);
                        }
                      }}
                    />
                    {label}
                  </label>
                ))}
              </fieldset>
              <p>Os gráficos também usam nomes, traços e marcadores para diferenciar os dados.</p>
              {error && <p role="status">{error}</p>}
              <button
                className="button small"
                onClick={() => {
                  setOpen(false);
                  trigger.current?.focus();
                }}
              >
                Fechar
              </button>
            </div>
          )}
        </>,
        document.body,
      )}
    </>
  );
}
