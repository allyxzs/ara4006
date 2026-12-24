# 💍 ARA 4006 — Organizer · Wedding: Detailed Usage Guide

![Banner](banner.svg)

## English

ARA 4006 is the **Organizer** in the Wedding celebrations family: a Crystal-first, local-first, trilingual (EN/PT-BR/ES) agent for planning a wedding without handing the couple's private details to a cloud service. It helps turn a loose celebration idea into a calm, ordered plan: guest list, ceremony and reception timeline, vendor tasks, budget checkpoints, rehearsal notes and day-of responsibilities.

### What the Organizer does

- **Plan the arc of the day** — ceremony, photos, reception, speeches, cake, first dance and farewell, each with an owner and a buffer.
- **Track people, not just tasks** — guests, wedding party, vendors and family contacts, with roles and arrival times.
- **Keep budgets honest** — planned vs. actual amounts per category, with early warnings before deposits are due.
- **Stay local-first** — data lives in the browser / local files; nothing is sent anywhere unless you export it yourself.
- **Speak three languages** — every screen and document is available in English, Portuguese (Brazil) and Spanish, so both families can follow the same plan.

### Quick start (web)

1. Open `index.html` in a browser, or visit the published GitHub Pages site.
2. Choose your language (EN / PT-BR / ES) in the header.
3. Create the celebration, add the couple, date, venue and guest count.
4. Walk the checklist from venue booking to the final farewell; tick items off as vendors confirm.
5. Export or print the timeline for the wedding party before the rehearsal.

### Crystal core

The planning rules live in Crystal (`src/ara4006.cr`), with a runnable demo (`src/demo.cr`) and specs (`spec/ara4006_spec.cr`). Crystal is the primary implementation; the web page mirrors its vocabulary so the two never drift apart.

```bash
# Run the Crystal specs
crystal spec

# Run the Crystal demo
crystal run src/demo.cr

# Run the web checks (Node 20+)
node tests/run.mjs
```

### Project layout

| Path | Purpose |
| --- | --- |
| `index.html` | Local-first web app (EN/PT-BR/ES) |
| `src/ara4006.cr` | Crystal core: celebration, guests, timeline, budget |
| `src/demo.cr` | Crystal demo scenario |
| `spec/ara4006_spec.cr` | Crystal specs |
| `tests/run.mjs` | Web checks |
| `docs/` | Banner, screenshot, demo and this guide |
| `examples/scenarios.md` | Worked wedding scenarios |

### Privacy

Wedding plans contain names, addresses, budgets and family details. ARA 4006 is local-first by design: no account, no tracking, no server. Sharing happens only when you deliberately export a file or print a page.

---

## Português (Brasil)

O ARA 4006 é o **Organizador** da família de celebrações Wedding: um agente em Crystal, local-first e trilíngue (EN/PT-BR/ES) para planejar um casamento sem entregar os dados privados do casal a um serviço na nuvem. Ele transforma uma ideia solta de celebração em um plano calmo e ordenado: lista de convidados, cronograma da cerimônia e da festa, tarefas de fornecedores, marcos de orçamento, anotações do ensaio e responsabilidades do grande dia.

### O que o Organizador faz

- **Planeja o arco do dia** — cerimônia, fotos, recepção, discursos, bolo, primeira dança e despedida, cada item com responsável e folga.
- **Acompanha pessoas, não só tarefas** — convidados, padrinhos, fornecedores e contatos da família, com papéis e horários de chegada.
- **Mantém o orçamento honesto** — valores previstos e reais por categoria, com alertas antes dos vencimentos.
- **Permanece local-first** — os dados ficam no navegador / arquivos locais; nada é enviado sem você exportar.
- **Fala três línguas** — cada tela e documento existe em inglês, português (Brasil) e espanhol, para as duas famílias acompanharem o mesmo plano.

### Início rápido (web)

1. Abra `index.html` no navegador ou visite o site publicado no GitHub Pages.
2. Escolha o idioma (EN / PT-BR / ES) no cabeçalho.
3. Crie a celebração e adicione casal, data, local e número de convidados.
4. Percorra a lista de verificação, da reserva do espaço à despedida final.
5. Exporte ou imprima o cronograma para os padrinhos antes do ensaio.

### Núcleo Crystal

As regras de planejamento vivem em Crystal (`src/ara4006.cr`), com demonstração executável (`src/demo.cr`) e especificações (`spec/ara4006_spec.cr`). Crystal é a implementação principal; a página web espelha seu vocabulário.

```bash
crystal spec
crystal run src/demo.cr
node tests/run.mjs
```

### Privacidade

Planos de casamento contêm nomes, endereços, orçamentos e detalhes de família. O ARA 4006 é local-first por desenho: sem conta, sem rastreamento, sem servidor.

---

## Español

ARA 4006 es el **Organizador** de la familia de celebraciones Wedding: un agente en Crystal, local-first y trilingüe (EN/PT-BR/ES) para planificar una boda sin entregar los datos privados de la pareja a un servicio en la nube. Convierte una idea suelta de celebración en un plan tranquilo y ordenado: lista de invitados, cronograma de la ceremonia y la recepción, tareas de proveedores, hitos de presupuesto, notas del ensayo y responsabilidades del gran día.

### Qué hace el Organizador

- **Planifica el arco del día** — ceremonia, fotos, recepción, discursos, pastel, primer baile y despedida, cada uno con responsable y margen.
- **Sigue a las personas, no solo tareas** — invitados, cortejo, proveedores y contactos familiares, con roles y horarios de llegada.
- **Mantiene el presupuesto honesto** — montos previstos y reales por categoría, con avisos antes de los vencimientos.
- **Sigue siendo local-first** — los datos viven en el navegador / archivos locales; nada se envía sin que tú lo exportes.
- **Habla tres idiomas** — cada pantalla y documento existe en inglés, portugués (Brasil) y español, para que ambas familias sigan el mismo plan.

### Inicio rápido (web)

1. Abre `index.html` en el navegador o visita el sitio publicado en GitHub Pages.
2. Elige tu idioma (EN / PT-BR / ES) en el encabezado.
3. Crea la celebración y añade pareja, fecha, lugar y número de invitados.
4. Recorre la lista de verificación, de la reserva del lugar a la despedida final.
5. Exporta o imprime el cronograma para el cortejo antes del ensayo.

### Núcleo Crystal

Las reglas de planificación viven en Crystal (`src/ara4006.cr`), con una demostración ejecutable (`src/demo.cr`) y especificaciones (`spec/ara4006_spec.cr`). Crystal es la implementación principal; la página web refleja su vocabulario.

```bash
crystal spec
crystal run src/demo.cr
node tests/run.mjs
```

### Privacidad

Los planes de boda contienen nombres, direcciones, presupuestos y detalles familiares. ARA 4006 es local-first por diseño: sin cuenta, sin rastreo, sin servidor.
