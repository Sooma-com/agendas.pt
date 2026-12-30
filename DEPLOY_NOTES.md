# Deploy do merge upstream 2.0.0 no `bill` (book.sooma.com)

Produção hoje: `calrs 1.15.0 (0a5bea2)`, binário `/opt/calrs/calrs`, templates em
`/opt/calrs/templates` (o binário lê-os do diretório de trabalho `/opt/calrs`), dados em
`/var/lib/calrs` (`calrs.db`, `secret.key`, `logo.png`, `avatars/`), serviço `calrs.service`
a ouvir em `127.0.0.1:3000` atrás do nginx. `_migrations` vai até
`068_booking_unique_per_member`.

As versões 1.16 e 1.17 do fork nunca chegaram à produção, por isso estas notas cobrem tudo
desde a 1.15 (fork) até à 2.0.0 (upstream) com as funcionalidades do Agendas.pt.

## 1. Antes

1. Ler este ficheiro e o `MERGE_NOTES.md` até ao fim.
2. Compilar o binário de release a partir do commit do merge (`cargo build --release`) numa
   máquina com a mesma glibc do `bill` (ou no próprio `bill`), e confirmar
   `./calrs --version` → `calrs 2.0.0 (<sha>)`.
3. **Ensaio numa cópia**: copiar `/var/lib/calrs` para um diretório de teste, correr o binário
   novo com `CALRS_DATA_DIR` a apontar para a cópia, sem SMTP real e sem acesso de saída às
   agendas (o `secret.key` dá acesso às credenciais CalDAV guardadas: a cópia escreveria nas
   agendas reais). Ver nos logs as linhas `renamed fork migration` e a lista de migrations
   aplicadas; abrir `/`, um perfil, uma página de slots e o painel.

## 2. Backup (obrigatório, não há downgrade)

Parar o serviço para o backup ser consistente e copiar **o diretório de dados inteiro**
(incluindo `-wal`/`-shm` se existirem), o binário e os templates:

```
systemctl stop calrs
ts=$(date +%Y%m%d-%H%M%S)
tar -C /var/lib -czf /root/calrs-data-pre-2.0.0-$ts.tgz calrs
cp -a /opt/calrs/calrs /opt/calrs/calrs.pre-2.0.0-$ts
tar -C /opt/calrs -czf /opt/calrs/templates.pre-2.0.0-$ts.tgz templates
```

O backup restic para o `srv2` corre à parte; não substitui este.

## 3. Instalar

```
install -o root -g root -m 0755 calrs /opt/calrs/calrs
rm -rf /opt/calrs/templates && cp -a templates /opt/calrs/templates
systemctl start calrs
journalctl -u calrs -f
```

Os templates **têm** de ser os do mesmo commit: o binário 2.0 com os templates 1.15 não
arranca as páginas (variáveis e includes novos).

## 4. Migrations

No primeiro arranque, `db::migrate()`:

1. Renomeia em `_migrations` os nomes do fork para os nomes novos (13 linhas no máximo, numa
   transação, com log). Em produção: `058`–`064` do fork → `20260901000001`–`…07`, e
   `065`–`068` do fork → `058`–`061` do upstream. Nenhuma tabela é alterada por este passo.
2. Aplica as migrations que faltam, **cerca de 33 na produção**: `062_sms_notifications`,
   `063_booking_horizon`, `064` a `081` do upstream e as 22 timestamped do upstream
   (`20261107…` a `20261108…`, ver `CHANGELOG.md`, secção 2.0.0-beta.3), mais a do fork
   `20261202040000_effective_availability_rules` (uma vista).
3. A `074` renomeia slugs de tipos de evento de equipa repetidos dentro da mesma equipa
   (verificado: não há nenhum em produção). A `081` recria índices: alguns segundos.

Uma base de dados migrada **não volta** a funcionar com o binário 1.15 (colunas, triggers e
reservas guardadas em UTC). Rollback = restaurar o backup completo (ponto 7).

## 5. Configuração a rever depois do arranque

- **`german_formal`**: Admin → Sistema → "Tratamento em alemão" → Formal (Sie). O fork tinha o
  alemão sempre formal; o upstream tem `de` informal e `de-formal`.
- **Proxies de confiança** (`CALRS_TRUSTED_PROXIES`, novo): os limites por endereço (início de
  sessão, MFA, marcações, OAuth) só acreditam no `X-Forwarded-For` de um proxy de confiança.
  O nginx está no mesmo servidor e o calrs ouve em `127.0.0.1`, que está na lista por
  omissão: **não é preciso definir nada**. Se um dia o calrs ouvir noutro endereço ou ficar
  atrás de outro proxy, definir a lista (ou `none` se for acedido diretamente).
- **SMS**: o limite diário passa a contar **segmentos faturados**, não mensagens (em
  português, um carácter fora do alfabeto GSM reduz o segmento a 70 caracteres). Se o SMS
  estiver configurado, rever o valor em Admin → E-mail e SMS.
- **Funcionalidades novas restritas a administradores por omissão**: webhooks de marcações,
  API REST (tokens pessoais e OAuth) e rodapé dos e-mails por tipo de evento. Ficam
  desligadas para os utilizadores até um administrador as ligar.
- **Exchange global (EWS)**: as contas existentes começam com o endereço "não confirmado".
  Não se aplica (a Sooma usa CalDAV), não fazer nada.
- **Favicon**: sem favicon carregado no admin, é servido o ícone Agendas.pt embutido.
  `/favicon.ico`, os PNG e o `site.webmanifest` continuam nos mesmos URLs.
- **Logótipo**: o `logo.png` existente continua a ser usado. Há agora um campo opcional para
  um logótipo do tema escuro; sem ele, o logótipo claro é branqueado no tema escuro, como
  antes.

Variáveis de ambiente novas desde a 1.15 (todas opcionais; o `calrs.service` atual chega):
`CALRS_TRUSTED_PROXIES`, `CALRS_SYNC_CONCURRENCY` (4), `CALRS_SYNC_MIN_AGE` (0),
`CALRS_SMS_*` e `CALRS_SMS_TWILIO_TRIAL`, `CALRS_ALLOW_PRIVATE_HOSTS` (já existia; a
verificação passou a ser feita em cada ligação). Nenhuma variável existente mudou de nome.

## 6. Mudanças de comportamento a saber

- URLs públicos continuam na raiz (`/manuel`, `/manuel/reuniao`). Links com `/u/` (que o
  código do upstream ainda gera em alguns sítios, e links antigos do upstream) respondem
  `308` para o mesmo caminho sem `/u/`.
- Os nomes de utilizador que coincidem com uma rota (`about`, `dashboard`, `team`, `u`, …)
  passam a ser recusados nas definições. Verificado: nenhum utilizador da produção tem um.
- O painel e as páginas públicas têm layouts novos (upstream): cartões, listas paginadas e
  pesquisa no servidor, secções de reuniões e ordem da página.
- Novas marcações guardam instantes UTC; as antigas mantêm a leitura antiga.
- Pedidos pendentes podem bloquear o horário e expirar (por omissão não expiram).
- Uma regra de repetição que o calrs não sabe expandir passa a contar como ocupado (antes
  contava como livre): alguns anfitriões podem perder disponibilidade. O Diagnóstico mostra
  qual é o evento.
- Uma resposta CalDAV inválida passa a ser uma falha de sincronização (com e-mail ao dono ao
  fim de uma hora), em vez de uma agenda vazia.
- **Correção**: os eventos escritos na agenda do anfitrião (CalDAV) ficavam à hora errada
  quando o convidado estava noutro fuso horário (bug do fork, ver `MERGE_NOTES.md` §4).
  Os eventos já escritos não são corrigidos; os novos e os reagendados ficam certos.
- ES e IT passam a tratar o leitor por tu/tú (ficheiros do upstream).
- Os logs passam a ter alvos mais finos (`calrs::web::booking`, …); filtros `RUST_LOG` por
  prefixo continuam a funcionar.

## 7. Verificação depois do deploy

1. `curl -s -o /dev/null -w '%{http_code}' https://book.sooma.com/` e um perfil.
2. Painel com um utilizador real: Marcações, Fontes (sincronizar uma), Diagnóstico.
3. Página de slots de um tipo de evento pessoal e de um de equipa, em PT e EN (seletor de
   idioma), e `/about`.
4. Uma marcação de teste num tipo de evento de teste: e-mail, `.ics`, evento na agenda Sooma
   à hora certa, cancelamento.
5. `sqlite-ro /var/lib/calrs/calrs.db "SELECT name FROM _migrations ORDER BY name"`: nenhum
   nome antigo do fork (`058_follow…`, `065_resources`, …).

## 8. Rollback

```
systemctl stop calrs
rm -rf /var/lib/calrs && tar -C /var/lib -xzf /root/calrs-data-pre-2.0.0-<ts>.tgz
cp -a /opt/calrs/calrs.pre-2.0.0-<ts> /opt/calrs/calrs
rm -rf /opt/calrs/templates && tar -C /opt/calrs -xzf /opt/calrs/templates.pre-2.0.0-<ts>.tgz
systemctl start calrs
```

Perdem-se as marcações e alterações feitas depois do backup. Reaplicar à mão o que for
preciso a partir dos e-mails de confirmação.

---

# Deploy da 2.1.0 (upstream 2.0.1 a 2.1.0)

Vale tanto para quem já está na 2.0.0 do fork como para um deploy direto a partir da 1.15:
nesse caso, seguir primeiro as secções acima e acrescentar o que está aqui.

## Backup e instalação

Iguais às secções 2 e 3 (binário e templates do mesmo commit). Rollback = restaurar o
backup e o binário anterior juntos: as migrations novas não se desfazem.

## Migrations novas (7, automáticas)

`20261227154018_expire_pending_at_start` a `20261227200036_host_sms_claims`. Uma altera
dados: os pedidos `pending` cuja reunião já começou passam a `declined` com
`pending_expired_at` preenchido, **sem e-mail, SMS nem webhook**, e os pedidos sem prazo
passam a expirar no início da reunião. Ver antes quantos há:

```
sqlite-ro /var/lib/calrs/calrs.db "SELECT COUNT(*) FROM bookings WHERE status = 'pending' AND datetime(start_at) <= datetime('now')"
```

## Mudanças de comportamento

- **Lembretes aos anfitriões**: depois do arranque, o worker pode enviar e-mail aos
  anfitriões sobre pedidos ainda abertos (até dois lembretes por pedido, mesmo sem prazo).
- **Agendas novas desligadas**: ao adicionar uma fonte, o utilizador escolhe que agendas
  sincronizar antes de qualquer evento ser lido. As fontes e agendas existentes ficam como
  estão.
- **Alertas ao anfitrião** (Perfil e definições → Notificações de marcações): e-mail e SMS
  à escolha para pedidos, confirmações automáticas, lembretes, cancelamentos e
  reagendamentos. O SMS do anfitrião começa desligado, exige verificar o número e
  conta para o limite diário de SMS da instância.
- **Reagendar pelo anfitrião**: em Marcações, o anfitrião pode mudar a hora diretamente.
- **Estado "Expirada — Sem resposta"** no histórico e nas estatísticas (a API continua a
  devolver `declined`).
- **MCP**: seis ferramentas só de leitura (fila de aprovações, marcações, identidade,
  horários livres), com consentimento OAuth explícito.

## Verificação depois do deploy

Além da secção 7: adicionar uma fonte de teste e confirmar que abre o seletor de agendas;
abrir Perfil e definições → Notificações de marcações; ver no painel o tempo restante de um
pedido pendente.
