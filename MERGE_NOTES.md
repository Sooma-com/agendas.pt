# Merge do upstream cal.rs v2.0.0 — notas

Branch `merge-upstream-2.0.0`, a partir de `origin/main` (`87cb2a69`).
Upstream: tag `v2.0.0` (`eac29735`). Merge-base: `70f25ac0` (v1.17.1).
877 commits novos no upstream, 133 no fork (127 sem merges).

## 0. Factos que corrigem o plano original

1. **A produção não está na 1.17.1.** O `bill` corre `1.15.0 (0a5bea2)` desde 23/09/2026:
   o branch `fix/team-booking-visibility`, sobre o `441ea1f`. O `_migrations` de produção vai
   até `068_booking_unique_per_member`; **não tem `069_sms_notifications` nem
   `070_booking_horizon`**. As 1.16 e 1.17 nunca chegaram a produção.
   Consequências: o passo de compatibilidade das migrations tem de funcionar com e sem
   `069`/`070`; o teste de upgrade parte dos dois binários (produção `0a5bea2` e `main`
   `87cb2a69`); as notas de deploy cobrem desde a 1.16.
2. **A correção de visibilidade das reservas de equipa** (setembro) está em
   `fix/team-booking-visibility` (produção) e `fix/team-booking-visibility-main`, mas **nunca
   entrou na `main`**. O upstream 2.0 continua a filtrar o dashboard por `accounts.user_id`
   (`src/web/dashboard.rs`). Tem de ser portada; sem isso, o upgrade é uma regressão em produção.
3. **O fork não está restrito a PT e EN.** O `a1b82030` restringiu, mas o `aa4233bb` repôs
   ES, FR, DE e IT. O fork tem 6 idiomas: EN, PT, ES, FR, DE, IT. Só removeu `pl` e `et`.
4. **`users.language` tem semânticas diferentes.** No upstream é a língua da interface do
   utilizador (NULL = segue o browser). No fork foi reaproveitada como língua por omissão dos
   conteúdos (default `pt`), e o seletor de língua da interface foi retirado das definições.

## 1. Inventário das funcionalidades do fork

Cada linha é um item da checklist da Fase 3.

### Rotas e URLs
- F1. **Páginas públicas na raiz**: `/{username}`, `/{username}/{slug}`, `/{username}/{slug}/book`
  em vez de `/u/...`. Rotas legadas `/{slug}` e `/{slug}/book` retiradas. Todos os links
  gerados (convites, embed, dashboard, emails, templates) sem `/u/`. `is_embeddable_path` e
  `is_booking_form_path` adaptados.
- F2. **Barra final normalizada** em todas as rotas (`tower_http::NormalizePath`, `main.rs`).
- F3. **`/about`**: página pública por idioma (AGPL, oferta do código-fonte, contacto
  `ajuda@sooma.pt` em PT e `support@sooma.com` nos outros), com link de voltar.
- F4. **Favicons Sooma** embutidos (`/favicon.ico`, 16, 32, apple-touch, android 192/512,
  `site.webmanifest`).

### Idiomas e traduções de conteúdo
- F5. **Locales**: EN, PT (pt-PT, reescrito a partir do pt-BR), ES, FR, DE, IT. `pl` e `et`
  removidos. DE, ES e IT harmonizados para registo formal (Sie / usted / Lei).
- F6. **Seletor de idioma público** (ícone de tradução, abre ao passar o rato), cookie
  `calrs_lang` e override `?lang=`. O cookie tem prioridade sobre `Accept-Language`
  (`i18n::detect_from_headers`). Só aparece nas páginas públicas, com os idiomas ativos do
  anfitrião ou da equipa.
- F7. **Páginas públicas seguem o idioma do visitante**, não o do anfitrião.
- F8. **Língua por omissão dos conteúdos + idiomas ativos por utilizador**
  (`users.language`, `users.active_languages`). Nas definições: seletor "Default content
  language" e checkboxes "Additional languages".
- F9. **Traduções de tipos de evento** (`event_type_translations`, `event_types.default_lang`):
  separadores por idioma no formulário (pessoal e de equipa), resolução do título e descrição
  em perfil, slots, marcação, cancelamento, reagendamento e emails ao convidado.
- F10. **Bio traduzível** (`user_translations`), com separadores nas definições.
- F11. **Nome e descrição de equipa traduzíveis** (`team_translations`), com separadores nas
  definições da equipa; resolvidos na página da equipa, slots e marcação.
- F12. **HTML com `Cache-Control: private, no-cache` e `Vary: Cookie`** (para a mudança de
  idioma não servir uma página em cache).
- F13. `translate="no"` e `<meta name="google" content="notranslate">` no `base.html`.

### Disponibilidade e calendário
- F14. **"Seguir o horário predefinido"** nos tipos de evento pessoais
  (`event_types.follow_default_availability`): slots, troubleshoot e formulários leem o
  horário do utilizador em vez das regras do tipo de evento.
- F15. **Escrita no CalDAV na hora local do anfitrião** (`DTSTART;TZID=…` + `VTIMEZONE`) em vez
  de UTC; o `.ics` do convidado continua em UTC; os recursos continuam em UTC.
- F16. **Fonte de calendário fixa na Sooma**: o formulário só pede nome, utilizador e
  palavra-passe; URL `https://caldav.sooma.com/calendars/` e backend CalDAV fixos no servidor;
  a edição preserva o URL guardado.
- F17. **Vista de semana / mês**: abre na primeira semana e no primeiro mês com
  disponibilidade; correção da semana que atravessa a mudança de mês (`weekOffset` em dias);
  alinhamento do marcador do dia atual; rótulo do dia centrado na vista de lista.

### Equipas e páginas públicas
- F18. **Página de equipa**: avatares por prioridade de marcação (peso no primeiro tipo de
  evento), cor por iniciais (`color_from_initials`), avatares fictícios de preenchimento
  (até 3), avatares com link para o perfil do membro, "Meet the team", texto "Prefer someone
  specific?", seletor entre equipas ("This isn't about X? Book with Y or Z"), descrição
  truncada a 3 linhas com [mais]/[menos].
- F19. **Cabeçalho dos slots**: pilha de avatares da equipa (mesma lógica), link para a
  página da equipa ou do perfil.
- F20. **Visibilidade das reservas de equipa no dashboard** (correção de setembro, ver §0.2).

### Marca
- F21. **Debranding**: "calrs" → "Agendas.pt" em títulos, emails (assinatura, teste SMTP),
  textos visíveis; rodapé "Powered by Sooma Labs · About"; placeholders "Sooma".
- F22. **Acento Sooma** `#d53832` (claro) / `#e0524c` (escuro) como tema por omissão.
- F23. **Logótipo**: `/logo` no cabeçalho público (alinhado à esquerda, 40 px, branco no modo
  escuro) e na barra lateral do dashboard (sem o wordmark "calrs").
- F24. **Ícones Lucide** na barra lateral, botão de tema de um só ícone (sistema / claro /
  escuro), link da versão para `Sooma-com/calrs`.
- F25. `README.md` próprio; `Dockerfile`, `.dockerignore` e `.github/workflows/publish.yml`
  removidos (deploy por binário nativo).
- F26. **`--version` com o SHA do git** (`build.rs` + `CALRS_GIT_SHA`).

### Segurança
- F27. Filtro de esquemas nos links markdown (`javascript:`, `data:`…). **O upstream 2.0 tem o
  seu próprio filtro** (`is_safe_link_destination`); fica o do upstream, mantendo o teste do fork.

### Outros
- F28. "Back to bookings" no reagendamento pelo anfitrião; "Assign to" no formulário.
- F29. Tipos de evento novos com vista de mês por omissão (revertido de semana).

## 2. Sobreposições com o upstream 2.0 e decisões propostas

| # | Fork | Upstream 2.0 | Proposta |
|---|---|---|---|
| D1 | `users.language` = língua dos conteúdos (default `pt`) | `users.language` = língua da interface; `public_page_language` (`visitor`/`host`) | Manter a semântica do fork (a mesma coluna serve as duas coisas, como hoje em produção). O dashboard segue `users.language`. `public_page_language` fica em `visitor` e o seletor é escondido, porque as páginas públicas seguem sempre o visitante (F7). **Confirmar.** |
| D2 | `active_languages` (idiomas com traduções de conteúdo) | `spoken_languages` (idiomas que o anfitrião fala, mostrados na landing) | Conceitos diferentes, manter os dois independentes. **Confirmar** se `spoken_languages` deve ter por omissão os idiomas ativos. |
| D3 | 6 locales, DE/ES/IT formais | 11 locales (+ `nl`, `ru`, `de-formal`, `pl`, `et`); DE informal + `de-formal` com `auth_config.german_formal` | Remover `nl`, `ru`, `pl`, `et`. DE: usar os ficheiros do upstream (`de` + `de-formal`, completos) e ativar `german_formal` na produção (equivale ao DE formal do fork). ES/FR/IT: os do fork têm ~1050 chaves, faltam ~1000. **Decidir** (ver §5, P1). |
| D4 | Seção de reuniões e ordem: não existe | `event_types.section`, `page_position`, `/dashboard/page-order` | Ficar com o do upstream. O texto da secção não é traduzível no modelo do fork; fica como follow-up. |
| D5 | Página de equipa e perfil personalizados (F18, F19) | Landing pages redesenhadas (#406, #416): cartão de visita, membros como faces, horário habitual | Reaplicar no layout novo: tradução de nome/descrição/bio, avatares ordenados por prioridade, link para o perfil, seletor entre equipas, [mais]/[menos]. **Não reaplicar** os avatares fictícios (o layout novo mostra faces com nomes, e caras inventadas ao lado de nomes reais enganam o visitante). **Confirmar.** |
| D6 | Favicon Sooma embutido (F4) | Favicon carregável no admin (1.21) com o caranguejo por omissão | Usar o mecanismo do upstream com o ícone Sooma como predefinição em vez do caranguejo; manter apple-touch, android e manifest do fork. |
| D7 | Barra final em todas as rotas (F2) | Só `/u/{username}/` → 308 | Manter o `NormalizePath` do fork (mais geral). |
| D8 | Rotas na raiz (F1) | `/u/...` e `/{slug}` legados | Rotas na raiz como no fork, e `/u/{*rest}` → 308 para `/{rest}`, para apanhar links que o código novo do upstream gere com `/u/` (emails, API, MCP, directory). **Confirmar.** |
| D9 | Formulário de fonte fixo na Sooma (F16) | Google OAuth, Microsoft Graph, EWS global, fontes geridas | Manter o formulário do fork; as integrações novas ficam no código mas sem entrada no formulário. |
| D10 | Link de markdown (F27) | `is_safe_link_destination` | Fica o do upstream. |
| D11 | Dashboard só em inglês em alguns pontos (fork) | Dashboard totalmente localizado (1.17+) | Fica o do upstream; os textos novos do fork (separadores de idioma, etc.) passam a chaves Fluent com EN e pt-PT. |
| D12 | Mensagens de erro das definições em inglês (fork) | `SettingsValues` (#206), erros traduzidos | Fica o do upstream, com os campos do fork por cima. |
| D13 | Dockerfile e workflow de publicação removidos (F25) | Existem | Continuar sem eles (deploy por binário no `bill`). |

## 3. Mapa de renomeação das migrations

Regra: as do upstream ficam com o nome do upstream (`001`–`081` e as `YYYYMMDDHHMMSS`). As
seis do fork que duplicavam migrations do upstream (`065`–`070`) desaparecem: o SQL é
idêntico byte a byte ao de `058`–`063` do upstream, por isso a base de dados não muda, só o
nome registado. As sete exclusivas do fork (`058`–`064`) passam a ter timestamp, para não
colidirem com a numeração do upstream (que ficou congelada em `081`, #333).

| Nome no fork (registado em `_migrations`) | Nome novo | SQL |
|---|---|---|
| `058_follow_default_availability` | `20260901000001_follow_default_availability` | inalterado |
| `059_…` a `064_team_translation_name` | `20260901000002_…` a `20260901000007_team_translation_name` | inalterado |
| `065_resources` | `058_resources` (upstream) | idêntico |
| `066_resource_sync_error` | `059_resource_sync_error` | idêntico |
| `067_resource_teams` | `060_resource_teams` | idêntico |
| `068_booking_unique_per_member` | `061_booking_unique_per_member` | idêntico |
| `069_sms_notifications` | `062_sms_notifications` | idêntico (não existe em produção) |
| `070_booking_horizon` | `063_booking_horizon` | idêntico (não existe em produção) |
| — | `20261202040000_effective_availability_rules` (nova, ver §4) | vista |

Os timestamps `20260901…` são anteriores a todas as migrations timestamped do upstream
(a primeira é de outubro de 2026), por isso numa base nova correm antes delas, na mesma
ordem em que correram em produção. `scripts/check-migrations.sh origin/main` reclama porque o
branch renomeia ficheiros já lançados; é esperado e é precisamente o que o passo de
compatibilidade resolve.

**Passo de compatibilidade** (`db::rename_fork_migrations`, chamado no início de
`db::migrate`, antes de aplicar migrations): numa transação, para cada par
`(antigo, novo)` de `FORK_MIGRATION_RENAMES`, se `_migrations` tem o antigo e não tem o novo,
faz `UPDATE _migrations SET name = novo WHERE name = antigo` e regista em log
(`tracing::info`). Se tiver os dois (não devia acontecer), deixa os dois e avisa. É
idempotente: na segunda execução não encontra nomes antigos. Numa base sem `_migrations`
(instalação nova) não faz nada. A chave de `_migrations` é o nome completo, por isso a
"colisão do 058" que o plano receava não existe; o mapa trabalha sobre uma fotografia dos
nomes tirada antes de qualquer `UPDATE`, para `065_resources → 058_resources` nunca
apanhar `058_follow_default_availability`.

Depois do passo, as migrations do upstream que a produção ainda não tem (`062`, `063` quando
vem do `0a5bea2`; `064`–`081` e as timestamped) correm normalmente.

Testes (`src/db.rs`): base criada com o histórico do fork de produção (até `068`) e do
`main` (até `070`), com dados em todas as tabelas do fork; depois do `migrate` duas vezes,
os nomes em `_migrations` são exatamente os do binário novo, o esquema (colunas, índices,
triggers) é igual ao de uma base nova, e os dados continuam lá. Mais um teste de que uma
base do upstream não é tocada. Resultado do teste real com os binários na §6.

## 4. Alterações portadas para os módulos novos

O `src/web/mod.rs` do fork (33 mil linhas) foi substituído pelo do upstream, que está
dividido por áreas. Cada alteração do fork foi portada para o ficheiro onde esse código vive
agora. Código do fork que não tem equivalente no upstream ficou num módulo próprio,
`src/web/content_langs.rs` (idiomas de conteúdo e traduções), para não espalhar a lógica.

| Funcionalidade | Onde estava no fork | Onde está agora |
|---|---|---|
| F1 rotas na raiz, `/u/` → 308 | `mod.rs` (router) | `web/mod.rs` (`create_router`, `RESERVED_TOP_LEVEL`, `is_embeddable_path`), `public_pages.rs` (`redirect_u_prefix`); links sem `/u/` em `pending.rs`, `branding.rs`, `dashboard.rs`, `invites.rs`, `directory.rs`, `landing.rs`, `questions.rs` e nos templates |
| F1 nomes reservados | — (novo) | `dashboard.rs` (`settings_save`: o nome de utilizador não pode ser uma rota) |
| F2 barra final | `main.rs` | `main.rs` (`NormalizePath`, servido com `into_make_service_with_connect_info` por causa dos proxies de confiança) |
| F3 `/about` | `mod.rs` | `public_pages.rs` (`about_page`), `templates/about.html` |
| F4/D6 favicons | `mod.rs` | `branding.rs` (rotas `favicon_*`; o favicon por omissão é o ícone Sooma em vez do caranguejo; o upload do admin continua a funcionar) |
| F6/F7 idioma do visitante, cookie `calrs_lang`, `?lang=` | `i18n.rs`, `base.html` | `i18n.rs` (`detect_from_headers` lê o cookie antes do `Accept-Language`; `de` → `de-formal` com `german_formal`), `base.html` (seletor e script) |
| F8/F10 idioma por omissão, idiomas ativos, bio traduzível | `mod.rs` (settings) | `dashboard.rs` (`SettingsForm`, `settings_extras`, `settings_save`), `content_langs.rs` |
| F9 traduções de tipos de evento | `mod.rs` (formulários, páginas públicas, marcação, emails) | `event_types.rs` (formulários pessoais e de equipa, duplicação copia as traduções), `public_pages.rs` (perfil, slots, formulário: pessoal, equipa e grupo dinâmico), `booking.rs` (`book_personal`, `book_team`, grupo dinâmico: título no idioma do convidado na confirmação e nos emails), `booking_actions.rs` (cancelamento e reagendamento pelo convidado, no idioma guardado na marcação) |
| F11 equipa traduzível, ordem por prioridade, cor | `mod.rs` | `teams.rs` (definições da equipa), `public_pages.rs` (`team_profile_page`, slots da equipa), `templates/team_profile.html`, `slots.html` |
| F12 `Cache-Control`/`Vary: Cookie` | `mod.rs` (middleware) | `web/mod.rs` (`csp_middleware`) |
| F14 seguir o horário predefinido | `mod.rs` (vários `SELECT` com `CASE`) | nova vista SQL `effective_availability_rules`; os leitores de regras (`availability.rs`, `overview_stats.rs`, `landing.rs`, `commands/event_type.rs`, `commands/booking.rs`) leem a vista; os formulários continuam a editar a tabela |
| F15 CalDAV em hora local | `email.rs` | `email/render.rs` (`generate_ics_caldav_local`), `calendar_push.rs` |
| F16 fonte Sooma | `mod.rs` | `sources.rs` (`SOOMA_CALDAV_URL`), `templates/source_form.html` |
| F17 vista de semana/mês | `slots.html` | `slots.html` (abre no primeiro mês e semana com horas; a correção da semana entre meses já existe no upstream, `a5776a03`) |
| F20 visibilidade das reservas de equipa | `mod.rs` (`booking_visible_to_user_sql!`) | `dashboard.rs` (`booking_visible_sql!`/`BOOKING_VISIBLE`: secções Pendentes e Próximas da página de marcações), `overview_stats.rs` (link para a linha). A regra é a `NOTE_HOSTS` do upstream mais os administradores da equipa |
| F21–F24 marca | templates, i18n | `base.html`, `dashboard_base.html`, `admin.html`, `embed.html`, títulos de todas as páginas, `Agendas.pt` em vez de `calrs` em todos os ficheiros `.ftl` |
| F26 SHA no `--version` | `build.rs` | `build.rs` (`embed_git_sha`, ao lado do `embed_migrations` do upstream) |

**Correção de um bug do fork (F15).** O fork escrevia o `DTSTART;TZID=<fuso do anfitrião>`
com a data e hora na parede **do convidado**. Com convidado e anfitrião em fusos diferentes, o
evento ficava na agenda do anfitrião à hora errada. Agora a hora local é calculada a partir
do instante UTC (`local_time_lines`), com testes (convidado em Paris às 10:00 → 09:00 em
Lisboa).

## 5. Decisões tomadas e perguntas em aberto

Sem resposta às perguntas, segui as propostas da §2:

- D1: `users.language` mantém a semântica do fork (língua por omissão dos conteúdos, que
  também define a língua do painel e dos emails). O seletor `public_page_language` não
  aparece; as páginas públicas seguem o visitante (cookie ou `Accept-Language`).
- D3/P1: ES, FR, IT e DE usam os ficheiros do upstream (completos). **ES e IT perdem o
  registo formal** do fork (voltam a tú/tu). DE: `de` informal mais `de-formal`; a ativar
  `german_formal` na produção para manter o "Sie". PT: pt-PT completo, traduzido por mim
  (1105 chaves novas ou alteradas), verificado por `scripts/check-pt-pt.py`. `ru`, `pl`,
  `et` removidos. `nl` foi removido no merge e reposto depois (2026-12-02): ficheiro do
  upstream com a marca Agendas.pt e as 19 chaves do fork traduzidas; também é idioma de
  conteúdo (separador NL nos formulários).
- D5: os avatares fictícios de preenchimento **não** foram reaplicados.
- D8: `/u/{*rest}` → 308 para a raiz.

Funcionalidades do fork que **não** voltaram, a confirmar:

- Avatares fictícios na página da equipa e nos slots (D5).
- Bio da equipa truncada a 3 linhas com [mais]/[menos]: o layout novo do upstream já mostra a
  descrição no cartão; o script não foi reaplicado.
- "Meet the team" e "Prefer someone specific?" (só existiam no layout antigo).
- Seletor de idioma na página de reagendamento do convidado: essa página segue o idioma
  guardado na marcação (regra do upstream), por isso um seletor não teria efeito.
- A lista "À espera da sua decisão" do painel e o contador da barra lateral continuam só com
  as marcações que o utilizador pode aprovar (dono do tipo de evento). O fork mostrava-as
  também ao membro atribuído, que depois não as podia aprovar.

Limitações conhecidas:

- Um utilizador alemão não consegue escolher `de-formal` para o painel: o seletor do fork só
  tem os seis idiomas de conteúdo. As páginas públicas seguem `german_formal`.
- `auth::generate_missing_usernames` (upstream) pode gerar um nome reservado (p. ex. `about`)
  a partir de um email; só o formulário das definições o recusa. Um nome reservado responde
  404 nas rotas de utilizador, nunca mostra a página de outra coisa.
- Título do tipo de evento (decisão do Manuel, 2026-12-02: idioma do cliente, não do
  anfitrião): em tudo o que diz respeito a uma marcação, o título é o da tradução no idioma
  guardado na marcação (`bookings.language`), com o título base como recurso. Isto cobre a
  página de confirmação, o `.ics`, os emails de marcação, aprovação, recusa, expiração,
  cancelamento (pelo convidado, pelo anfitrião, pela agenda e pela CLI), reagendamento e
  pedido de nova hora, os lembretes, os SMS, a reivindicação, o evento escrito na agenda e o
  Google Meet. Os textos dos emails ao convidado já seguiam o idioma da marcação (upstream);
  os emails ao anfitrião mantêm os textos no idioma do anfitrião, com o título no idioma do
  cliente. O payload dos webhooks e a API mantêm o título base (dados, não comunicação).
- `scripts/check-migrations.sh` falha neste PR (contra `origin/main` porque renomeia
  migrations lançadas; contra `v2.0.0` porque `20260901…` é anterior à migration mais recente
  do upstream). É o que se pretende: a ordem diferente entre uma base nova (migrations do fork
  depois da `081`) e a produção (antes da `062`) foi verificada pelo teste de upgrade, que
  compara o esquema completo e dá igual. O job de CI `check-migrations` vai falhar neste PR.

## 6. Checklist da Fase 3

Automático:

- [x] `cargo fmt --check`
- [x] `cargo clippy --all-targets -- -D warnings`
- [x] `cargo test`: 2505 passaram, 0 falharam, 2 ignorados (os do upstream). Nota: no sandbox
  não há DNS; 11 testes do upstream que resolvem `example.com` (EWS e fontes) só passaram com
  `example.com` no `/etc/hosts`. Não têm a ver com o merge.
- [x] `python3 scripts/check-pt-pt.py`: 2098 chaves, completo e pt-PT.
- [ ] `scripts/check-tzdata.sh`: não correu, o sandbox não chega a `data.iana.org` (403).
  Os dados vêm do upstream (`vendor/chrono-tz/tz/version`); o workflow `tzdata.yml` verifica.
- [x] Testes de migração em Rust (`src/db.rs`): histórico de produção e do `main`, nomes,
  esquema e dados; base do upstream intacta; idempotência.
- [x] **Teste real com binários**: base criada pelo binário de produção `1.15.0 (0a5bea2)` e
  pelo do `main` `1.17.1 (87cb2a69)`, com dados em todas as tabelas do fork (utilizador com
  idiomas ativos e bio traduzida, tipo de evento com tradução e a seguir o horário, equipa
  com tradução, recurso, marcação atribuída). O binário novo arranca duas vezes sobre cada
  uma: 68 → 120 e 70 → 120 migrations, nomes iguais aos de uma base nova, esquema (colunas,
  índices, triggers, vistas) igual, dados intactos, log `fork migration renamed in
  _migrations` para cada nome antigo.

Manual (Chromium, instância local com o binário novo):

- [x] F1 perfil em `/ana`, `/u/ana` → `/ana`; nomes reservados → 404
- [x] F2 barra final (`/ana/` → 308; em produção o `NormalizePath` trata antes)
- [x] F3 `/about` em PT e EN
- [x] F4 favicons (`/favicon.ico`, PNG, manifest nos links)
- [x] F5/F6/F7 seletor de idioma, `?lang=en` grava o cookie e muda o título para EN
- [x] F8/F10 definições: idioma predefinido e idiomas adicionais gravados; seletor de idioma
  das páginas públicas escondido
- [x] F9 formulário do tipo de evento com separadores PT/EN; tradução EN gravada
- [x] F11 página da equipa com nome PT e EN
- [x] F14 tipo de evento novo a seguir o horário predefinido; slots gerados pelo horário do
  utilizador
- [x] F15 `.ics` em hora local do anfitrião (testes unitários; UTC mantém-se para anfitriões
  em UTC)
- [x] F16 formulário de fonte sem URL
- [x] F17 abre no primeiro mês/semana com horas (código portado; não testado com um mês vazio)
- [x] F20 marcação atribuída visível ao membro (teste)
- [x] F21–F24 marca, acento, títulos, rodapé "Sooma Labs · Sobre"
- [x] Marcação de teste em EN: gravada com `language = en`, página de confirmação, `.ics` com
  o título EN
- [ ] Emails reais e SMS: sem SMTP nem gateway no sandbox; cobertos pelos testes de emails.
- [ ] Recursos: só pelos testes automáticos (não há feed ICS acessível).
- Logótipo: numa instância sem `logo.png` a barra lateral mostra uma imagem partida (a
  produção tem o logótipo carregado).


---

# Merge do upstream cal.rs v2.1.0 — notas

Branch `merge-upstream-2.1.0`, a partir de `origin/main` (`334b8484`). Upstream: tag `v2.1.0`
(`48801e95`). Merge-base: `eac29735` (v2.0.0). 65 commits novos no upstream (2.0.1 a 2.1.0).

## Conflitos e decisões

- **Rotas na raiz (F1)**: as rotas de marcação ganham o `finish_on_disconnect` do upstream
  (#480) sem voltar a `/u/` nem às rotas legadas `/{slug}`. Links novos do upstream com
  `/u/` (página de confirmação, definições, link de nova marcação dos pedidos expirados)
  passam para a raiz.
- **Pedidos de equipas privadas**: fica a regra nova do upstream (o e-mail de expiração não
  leva link com o token de convite).
- **Título no idioma da marcação**: as consultas alteradas pelo upstream no cancelamento
  pelo convidado e nos pedidos pendentes mantêm a tradução do título.
- **Favicon (D6)**: ícone Sooma por omissão; o `/favicon.ico` dos templates leva agora o
  `?v=` do upstream (#482), para o separador mudar logo depois de um upload.
- **Fonte de calendário (F16)**: o formulário continua só Sooma. Como as agendas novas
  passam a começar desligadas (#448), o formulário de edição ganhou o seletor de agendas
  do upstream (`partials/source_calendar_picker.html`), para onde o utilizador é levado
  depois de adicionar uma fonte. A edição continua a usar o URL guardado.
- **Fila de aprovações MCP**: `dashboard::PENDING_SCOPE` é só a do dono do tipo de evento,
  como no upstream. O `pending_scope!` do fork (visível a membros atribuídos e
  administradores da equipa) tem cinco parâmetros e deixava a fila MCP vazia.
- **Idiomas (D3)**: o árabe (`ar`, novo no upstream) não foi adicionado, como `ru`, `pl` e
  `et`. O suporte RTL do upstream fica no código e nos templates, sem efeito sem um idioma
  RTL. As chaves novas (49) e alteradas (7) do `pt` vinham em pt-BR e foram traduzidas para
  pt-PT; nas outras línguas, "calrs" passou a "Agendas.pt" nas chaves novas (SMS ao
  anfitrião, seletor de agendas, código de verificação).
- **README**: fica o do fork.

## Testes adaptados

- Removidos `edit_ews_source_keeps_the_backend_and_preset_on_errors` e
  `edit_ews_source_checks_the_stored_protocol_before_saving`: testam o seletor de backend e
  de preset, que o formulário Sooma não tem.
- `password_source_setup_fetches_only_the_calendar_picked_by_the_owner` aponta a fonte
  nova para o servidor DAV local com `CALRS_TEST_SOOMA_CALDAV_URL` (só em `cfg(test)`).
- `translate="no"` no `<html>`, o favicon em `/favicon.ico`, as rotas `/testuser/...` e o
  botão de tema sem cursor deslizante (fork) nas asserções dos testes novos do upstream.

## Verificação

- `cargo fmt --check`, `cargo clippy --all-targets -- -D warnings`, `cargo test` (2619
  passaram, 0 falharam, 2 ignorados), `scripts/check-migrations.sh origin/main` e
  `python3 scripts/check-pt-pt.py` (2147 chaves, completo e pt-PT).
- Como no merge da 2.0, os testes de EWS e fontes que resolvem `example.com`,
  `www.example.com` e `mail.example.com` precisam desses nomes no `/etc/hosts` do sandbox.
