"""Create the single academic hand-in from computed TypeScript data and real build captures."""

import json
import os
import re
import subprocess
from hashlib import sha256
from pathlib import Path
from xml.sax.saxutils import escape

from pypdf import PdfReader
from reportlab.lib import colors
from reportlab.lib.pagesizes import A4
from reportlab.lib.styles import ParagraphStyle
from reportlab.lib.utils import ImageReader
from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
from reportlab.pdfgen import canvas
from reportlab.platypus import Paragraph, Table, TableStyle

ROOT = Path(__file__).resolve().parents[1]
ART = ROOT / "artifacts/qa-final"
OUTPUT = ROOT / "output/pdf/T4F-Performance-Projeto-Integrador-V-Entrega.pdf"
SITE = "https://thiago-code-lab.github.io/Dashboards-Tour4Friends/"
REPO = "https://github.com/Thiago-code-lab/Dashboards-Tour4Friends"
MEMBERS = [
    "Daniel Fernando dos Santos",
    "Lucas Antonio Evangelista dos Santos",
    "Pablo Roberto da Silva Costa",
    "Thiago Cardoso Davi",
    "William Nunes Vilany",
]
INK = colors.HexColor("#23374c")
MUTED = colors.HexColor("#52677f")
BLUE = colors.HexColor("#8FA6DE")
SAGE = colors.HexColor("#7F9A80")
GREY = colors.HexColor("#4A4A4A")
LIGHT = colors.HexColor("#f1f4f9")
WIDTH, HEIGHT = A4
LEFT = 43
RIGHT = WIDTH - LEFT
BODY = RIGHT - LEFT


def fonts() -> None:
    options = [
        (
            Path("/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf"),
            Path("/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf"),
        ),
        (Path("C:/Windows/Fonts/segoeui.ttf"), Path("C:/Windows/Fonts/segoeuib.ttf")),
    ]
    for normal, bold in options:
        if normal.exists() and bold.exists():
            pdfmetrics.registerFont(TTFont("Body", str(normal)))
            pdfmetrics.registerFont(TTFont("Strong", str(bold)))
            pdfmetrics.registerFontFamily(
                "Body", normal="Body", bold="Strong", italic="Body", boldItalic="Strong"
            )
            return
    raise RuntimeError(
        "Instale DejaVu Sans ou disponibilize Segoe UI para gerar o documento."
    )


def number(value: float | None, decimals: int = 1) -> str:
    if value is None:
        return "—"
    return (
        f"{value:,.{decimals}f}".replace(",", "_").replace(".", ",").replace("_", ".")
    )


def paragraph(
    c: canvas.Canvas,
    text: str,
    y: float,
    size: float = 10.4,
    width: float = BODY,
    x: float = LEFT,
    bold: bool = False,
) -> float:
    style = ParagraphStyle(
        "body",
        fontName="Strong" if bold else "Body",
        fontSize=size,
        leading=size * 1.5,
        textColor=INK,
        spaceAfter=0,
    )
    block = Paragraph(text, style)
    _, height = block.wrap(width, HEIGHT)
    if y - height < 45:
        raise ValueError(f"Conteúdo excedeu a página: {text[:65]}")
    block.drawOn(c, x, y - height)
    return y - height - 12


def link(
    c: canvas.Canvas, text: str, url: str, x: float, y: float, size: float = 8.2
) -> None:
    c.setFont("Body", size)
    c.setFillColor(MUTED)
    c.drawString(x, y, text)
    c.linkURL(
        url,
        (
            x,
            y - 2,
            min(RIGHT, x + pdfmetrics.stringWidth(text, "Body", size)),
            y + size + 3,
        ),
        relative=0,
        thickness=0,
    )


def header(
    c: canvas.Canvas, page: int, title: str, subtitle: str, revision: str
) -> float:
    c.setFillColor(BLUE)
    c.rect(LEFT, HEIGHT - 43, 32, 3, fill=1, stroke=0)
    c.setFont("Body", 8)
    c.setFillColor(MUTED)
    c.drawString(LEFT + 43, HEIGHT - 43, "T4F PERFORMANCE · PROJETO INTEGRADOR V")
    c.setFont("Strong", 22)
    c.setFillColor(INK)
    c.drawString(LEFT, HEIGHT - 82, title)
    y = paragraph(c, subtitle, HEIGHT - 97, 9.2)
    c.setStrokeColor(colors.HexColor("#dce3ed"))
    c.line(LEFT, 38, RIGHT, 38)
    c.setFont("Body", 7)
    c.setFillColor(MUTED)
    c.drawString(LEFT, 24, f"Versão candidata · dados sintéticos · revisão {revision}")
    c.drawRightString(RIGHT, 24, f"{page} / 6")
    return y - 5


def table(
    c: canvas.Canvas, rows: list[list[str]], widths: list[float], y: float
) -> float:
    style = ParagraphStyle(
        "cell", fontName="Body", fontSize=8.8, leading=12, textColor=INK
    )
    content = [[Paragraph(str(value), style) for value in row] for row in rows]
    widget = Table(content, colWidths=widths)
    widget.setStyle(
        TableStyle(
            [
                ("BACKGROUND", (0, 0), (-1, 0), LIGHT),
                ("VALIGN", (0, 0), (-1, -1), "TOP"),
                ("TOPPADDING", (0, 0), (-1, -1), 8),
                ("BOTTOMPADDING", (0, 0), (-1, -1), 8),
                ("LINEBELOW", (0, 0), (-1, -1), 0.4, colors.HexColor("#e1e7ef")),
            ]
        )
    )
    _, height = widget.wrap(BODY, HEIGHT)
    if y - height < 48:
        raise ValueError("Tabela ultrapassou a margem inferior.")
    widget.drawOn(c, LEFT, y - height)
    return y - height - 18


def image(c: canvas.Canvas, path: Path, y: float, max_height: float) -> float:
    asset = ImageReader(str(path))
    width, height = asset.getSize()
    ratio = min(BODY / width, max_height / height)
    rendered_width, rendered_height = width * ratio, height * ratio
    c.drawImage(
        asset,
        LEFT + (BODY - rendered_width) / 2,
        y - rendered_height,
        rendered_width,
        rendered_height,
        mask="auto",
    )
    return y - rendered_height - 10


def cover(c: canvas.Canvas, data: dict, revision: str) -> None:
    y = header(
        c,
        1,
        "T4F Performance",
        "Projeto Integrador V - Big Data para Negócios",
        revision,
    )
    y = paragraph(c, "Fatec Ipiranga - Pastor Enéas Tognini", y - 30, 18, bold=True)
    y = paragraph(c, "Tour4Friends - planejamento de peregrinações", y, 14)
    y = paragraph(c, "Integrantes", y - 30, 12, bold=True)
    for member in MEMBERS:
        y = paragraph(c, escape(member), y, 12)
    y = paragraph(
        c,
        "Dados demonstrativos da base relacional 2027 em EUR. Os resultados não representam desempenho real nem disponibilidade hoteleira em tempo real.",
        y - 20,
    )
    paragraph(
        c,
        "Versão local revisada conforme o roteiro de ajustes PI V. Este documento não comprova publicação do site.",
        y,
        10,
    )
    link(c, "Código e documentação", REPO, LEFT, 120, 10)
    link(c, "Endereço configurado do site", SITE, LEFT, 95, 10)
    c.showPage()


def scope_page(c: canvas.Canvas, data: dict, revision: str) -> None:
    y = header(
        c,
        2,
        "Escopo e origem dos dados",
        "Cinco painéis e um gerador de orçamento separado",
        revision,
    )
    rows = [
        ["Página", "Finalidade"],
        [
            "Visão geral",
            "Quatro KPIs, demanda, mapa, exportação e aviso único de capacidade.",
        ],
        [
            "Demanda e previsões",
            "Histórico, previsão com limites explícitos, sazonalidade e cancelamentos.",
        ],
        [
            "Reservas e comercial",
            "Funil, conversão, busca, importação e exportação CSV.",
        ],
        [
            "Roteiros",
            "Mapa, saídas, viajantes e tabela com receita contratada e custo.",
        ],
        [
            "Hospedagem",
            "Consulta de viagem, capacidade estrutural e lista de hotéis para contactar.",
        ],
        [
            "Gerador de orçamento",
            "Busca de cliente, preenchimento de dados cadastrados e PDF preliminar.",
        ],
    ]
    y = table(c, rows, [BODY * 0.3, BODY * 0.7], y)
    y = paragraph(c, "Fontes e integridade", y, 13, bold=True)
    y = paragraph(
        c,
        "Snapshot derivado dos CSVs relacionais 2027 e planilha de capacidade das cidades. Cidades, categorias e parceiros são relacionados por identificadores. Lisboa permanece referência documental, sem inventar calendário ou tarifas.",
        y,
    )
    paragraph(
        c,
        "Mapa com coordenadas aproximadas; sete roteiros dos Caminhos Francês e Português. O mapa de fundo depende do OpenStreetMap; linhas e consulta por teclado continuam disponíveis se a rede falhar.",
        y,
    )
    c.showPage()


def overview_page(c: canvas.Canvas, data: dict, revision: str) -> None:
    k = data["kpis"]
    y = header(
        c,
        3,
        "Visão geral",
        "Indicadores do período de 01/01/2027 a 31/12/2027",
        revision,
    )
    y = image(c, ART / "overview-kpis.png", y, 90)
    rows = [
        ["Indicador", "Resultado", "Definição"],
        [
            "Reservas confirmadas",
            str(k["confirmed"]),
            "Reservas no recorte com status confirmado.",
        ],
        [
            "Viajantes atendidos",
            str(k["servedTravelers"]),
            "Participações em viagens concluídas até a referência da base.",
        ],
        [
            "Saídas organizadas",
            str(k["departures"]),
            "Saídas com início no período filtrado.",
        ],
        [
            "Ocupação contratada",
            number(k["occupancy"]) + "%",
            "Vagas-noite comprometidas / capacidade contratada nas mesmas datas.",
        ],
    ]
    y = table(c, rows, [BODY * 0.3, BODY * 0.2, BODY * 0.5], y)
    y = image(c, ART / "overview-panels.png", y, 210)
    paragraph(
        c,
        "Exportar indicadores gera um CSV do recorte. A capacidade deve ser conferida por hotel e noite; saldos entre datas diferentes não se compensam.",
        y,
        10,
    )
    c.showPage()


def hospitality_page(c: canvas.Canvas, data: dict, revision: str) -> None:
    y = header(
        c,
        4,
        "Hospedagens e pré-reserva",
        "Consulta de viagem e plano de contacto por pernoite",
        revision,
    )
    y = image(c, ART / "hospedagens-kpis.png", y, 90)
    rows = [
        ["Capacidade", "Prioridade de bloqueio"],
        ["Nota 1 - Crítica", "Bloqueio imediato; antecedência de 180 dias."],
        ["Nota 2 - Baixa", "Antecipar bloqueio em 90 dias."],
        ["Notas 3 a 5", "Fluxo normal; antecedência de 60, 45 ou 30 dias."],
        [
            "Ocupação projetada >= 80%",
            "Reservar imediatamente; confirmar saldo com o hotel.",
        ],
    ]
    y = table(c, rows, [BODY * 0.35, BODY * 0.65], y)
    for text in [
        "Cada noite é calculada pela data de início e pelo dia da etapa. O último dia é retorno, sem pernoite: total de noites = duração menos um.",
        "Somente parceiros vinculados ao roteiro são sugeridos. Em cidade crítica sem Premium, a interface sinaliza explicitamente o fallback para Conforto.",
        "A lista de hotéis mostra datas, quartos e comprometimento. Copiar a solicitação prepara um texto para envio; nenhuma reserva ou mensagem é enviada automaticamente.",
        "Quartos e vagas de pessoas são unidades diferentes. A base não informa reservas de outras operadoras; o saldo depende de confirmação com o parceiro.",
    ]:
        y = paragraph(c, text, y, 10.5)
    c.showPage()


def forecast_page(c: canvas.Canvas, data: dict, revision: str) -> None:
    f = data["forecast"]
    y = header(
        c,
        5,
        "Demanda e evidências",
        "Amostra explícita e limites da previsão",
        revision,
    )
    y = paragraph(
        c,
        f"Histórico disponível: {f['sample']} meses completos. {escape(f['reason'])}",
        y,
    )
    y = paragraph(
        c,
        "Uma amostra curta pode impedir seleção de modelos e teste final independente. Nesses casos, o painel informa a limitação e não apresenta métricas de validação inventadas.",
        y,
    )
    y = paragraph(c, "Sazonalidade", y, 13, bold=True)
    y = paragraph(c, escape(data["seasonal"]["conclusion"]), y)
    y = paragraph(c, "Cancelamentos", y, 13, bold=True)
    y = paragraph(c, escape(data["cancellations"]["conclusion"]), y)
    y = paragraph(c, "Acessibilidade dos gráficos", y, 13, bold=True)
    paragraph(
        c,
        "Rótulos diretos, traços e marcadores distinguem séries sem depender apenas de cor. Os dados podem ser consultados em tabela. O menu oferece seis modos de visualização, navegação por teclado e persistência local.",
        y,
    )
    c.showPage()


def delivery_page(c: canvas.Canvas, data: dict, revision: str) -> None:
    y = header(
        c,
        6,
        "Entrega e dependências",
        "Arquitetura, validação e pontos dependentes de fonte externa",
        revision,
    )
    for title, text in [
        (
            "Arquitetura",
            "React e TypeScript, páginas sob demanda, agregações memoizadas, validação Zod e dados estáticos derivados das fontes relacionais. O laboratório FastAPI/PostgreSQL permanece separado do site estático.",
        ),
        (
            "Validação reproduzível",
            "npm test; npm run typecheck; npm run build; npm run test:e2e; npm run qa:audit. As capturas deste documento são produzidas pelo build local. Consulte os resultados da execução, sem interpretar os comandos como prova de aprovação.",
        ),
        (
            "Preferências do cliente",
            "O orçamento usa a reserva mais recente ou o lead cadastrado. As respostas originais do formulário não foram fornecidas; a interface informa essa origem para revisão.",
        ),
        (
            "Modelo oficial de orçamento",
            "A exportação PDF funciona com layout preliminar. A adequação estrita ao modelo da empresa depende do arquivo oficial, ainda ausente.",
        ),
        (
            "Limitações operacionais",
            "Não há disponibilidade hoteleira em tempo real, envio automático de mensagens ou confirmação de bloqueio. A consulta produz um plano para contacto humano com parceiros.",
        ),
    ]:
        y = paragraph(c, title, y, 12, bold=True)
        y = paragraph(c, text, y, 10.5)
    link(c, "Fontes e instruções no repositório", REPO, LEFT, y - 5, 9)
    link(
        c,
        "Site configurado (publicação não verificada nesta revisão)",
        SITE,
        LEFT,
        y - 28,
        9,
    )
    c.showPage()


def main() -> None:
    fonts()
    data = json.loads((ART / "report-data.json").read_text(encoding="utf8"))
    source_sha = (
        os.environ.get("RELEASE_SOURCE_SHA")
        or subprocess.check_output(
            ["git", "rev-parse", "HEAD"], cwd=ROOT, text=True
        ).strip()
    )
    if not re.fullmatch(r"[a-f0-9]{40}", source_sha):
        raise ValueError("Revisão de origem inválida.")
    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    document = canvas.Canvas(str(OUTPUT), pagesize=A4, pageCompression=1)
    document.setTitle("T4F Performance - Projeto Integrador V - Ajustes")
    document.setAuthor("Grupo T4F Performance - Fatec Ipiranga")
    for render in [
        cover,
        scope_page,
        overview_page,
        hospitality_page,
        forecast_page,
        delivery_page,
    ]:
        render(document, data, source_sha[:8])
    document.save()
    reader = PdfReader(OUTPUT)
    if len(reader.pages) != 6 or not all(
        page.extract_text().strip() for page in reader.pages
    ):
        raise ValueError("Relatório incompleto.")
    if not all(member in reader.pages[0].extract_text() for member in MEMBERS):
        raise ValueError("Integrantes ausentes na capa.")
    manifest = {
        "file": OUTPUT.name,
        "pages": 6,
        "sha256": sha256(OUTPUT.read_bytes()).hexdigest(),
        "sourceSha": source_sha,
        "datasetSha256": data["datasetSha256"],
        "visualInspection": "required: render and inspect every page",
    }
    OUTPUT.with_suffix(".manifest.json").write_text(
        json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf8"
    )
    print(f"PDF gerado: {OUTPUT} (6 páginas). Renderize para inspeção visual.")


if __name__ == "__main__":
    main()
