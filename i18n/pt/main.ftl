# Booking confirmation page (templates/confirmed.html)

confirmed-page-title-pending = Marcação pendente
confirmed-page-title-booked = Marcação confirmada

confirmed-heading-reschedule-requested = Reagendamento solicitado
confirmed-heading-rescheduled = Reagendado!
confirmed-heading-pending = Confirmação pendente
confirmed-heading-booked = Está marcado!

confirmed-subtitle-reschedule-requested = O seu pedido de reagendamento foi enviado a { $host }. Receberá um e-mail em { $email } assim que for aprovado.
confirmed-subtitle-rescheduled = A sua marcação foi reagendada. Foi enviado um e-mail de confirmação para { $email }.
confirmed-subtitle-pending = O seu pedido de marcação foi enviado a { $host }. Receberá um e-mail em { $email } assim que for confirmado.
confirmed-subtitle-booked = Foi enviado um e-mail de confirmação para { $email }.

confirmed-detail-event = Evento:
confirmed-detail-date = Data:
confirmed-detail-time = Hora:
confirmed-detail-with = Com:
confirmed-detail-location = Localização:
confirmed-detail-notes = Notas:
confirmed-detail-additional-guests = Convidados adicionais:

confirmed-book-another = Marcar outro horário

confirmed-add-to-calendar = Adicionar à agenda

# Slot picker (templates/slots.html)

slots-location-video = Videochamada
slots-location-phone = Chamada telefónica
slots-location-google-meet = Google Meet

slots-tz-label = O seu fuso horário
slots-tz-fixed = Horas apresentadas no fuso horário { $tz }
slots-time-format-label = Formato da hora
tz-group-common = Fusos horários comuns
tz-region-africa = África
tz-region-america = Américas
tz-region-antarctica = Antártida
tz-region-arctic = Ártico
tz-region-asia = Ásia
tz-region-atlantic = Oceano Atlântico
tz-region-australia = Austrália
tz-region-europe = Europa
tz-region-indian = Oceano Índico
tz-region-pacific = Oceano Pacífico
slots-offset-note-day = As horas de %1 estão em %2 (a hora muda a %3).
slots-offset-note-range = A hora muda a %1: a partir daí, as horas estão em %2.

slots-view-month = Vista mensal
slots-view-week = Vista semanal
slots-view-column = Vista de coluna

slots-weekday-mon = Seg
slots-weekday-tue = Ter
slots-weekday-wed = Qua
slots-weekday-thu = Qui
slots-weekday-fri = Sex
slots-weekday-sat = Sáb
slots-weekday-sun = Dom

slots-weekday-mon-short = S
slots-weekday-tue-short = T
slots-weekday-wed-short = Q
slots-weekday-thu-short = Q
slots-weekday-fri-short = S
slots-weekday-sat-short = S
slots-weekday-sun-short = D

slots-select-date = Selecione uma data
slots-loading-availability = A carregar disponibilidade...
slots-click-highlighted = Clique numa data destacada para ver os horários disponíveis
slots-bookable-range-both = Disponível para marcação de { $from } a { $until }
slots-bookable-range-from = Disponível para marcação a partir de { $from }
slots-bookable-range-until = Disponível para marcação até { $until }
slots-no-longer-bookable = Este evento já não está disponível para marcação.
slots-no-times-month = Não há horários disponíveis este mês
slots-no-times-day = Não há horários disponíveis neste dia
slots-no-availability-participants = Não foi encontrada disponibilidade para todos os participantes este mês
slots-week-more = mais

# Booking form (templates/book.html)

book-page-title = Marcar { $title }
book-back-to-times = Voltar aos horários
book-name-label = O seu nome
book-name-placeholder = Joana Silva
book-email-label = E-mail
book-email-placeholder = joana@exemplo.com
book-email-invalid = Introduza um endereço de e-mail completo, com o domínio (p. ex.: joana@exemplo.com).
book-notes-label = Notas
book-notes-optional = (opcional)
book-notes-placeholder = Algo que gostaria de discutir?
book-additional-guests-label = Convidados adicionais
book-additional-guests-hint = (opcional, até { $max })
book-add-guest-btn = + Adicionar e-mail de convidado
book-guest-email-placeholder = colega@exemplo.com
book-phone-label = Número de telefone
book-phone-placeholder = 912 345 678
book-phone-help = Números locais funcionam; sem o + inicial, assumimos { $country }.
book-phone-optional-consequence = Deixe em branco se preferir não receber mensagens de texto sobre este agendamento.
book-phone-required = Este agendamento exige um número de telefone.
book-phone-invalid-title = Número de telefone inválido
book-phone-invalid = Indique, por favor, um número para o qual possamos enviar SMS, ou deixe o campo em branco.
book-phone-country-search = Procurar
book-phone-country-label = Selecione o país
book-phone-country-none = Nenhum país selecionado
book-phone-country-no-results = Nenhum país corresponde a esta pesquisa
captcha-label = Verificação de segurança
captcha-initial-state = Confirme que é humano
captcha-verifying = A verificar...
captcha-solved = É humano
captcha-error = Erro
captcha-troubleshooting = Resolução de problemas
captcha-wasm-disabled = Ative o WASM para uma resolução significativamente mais rápida
captcha-verify-aria = Clique para confirmar que é humano
captcha-verifying-aria = A verificar, aguarde
captcha-verified-aria = Verificado
captcha-required = Confirme que é humano
captcha-error-aria = Ocorreu um erro, tente novamente
book-confirm-button = Confirmar marcação

# SMS notifications (src/sms/message.rs).
#
# These are text messages, billed per 160-character segment (70 if the text
# contains any character outside the GSM-7 alphabet, which includes most
# accented letters). Keep them short and plain.

sms-confirmed = Agendamento confirmado: { $event }, { $date } às { $time } ({ $tz }).
sms-cancelled = Agendamento cancelado: { $event }, { $date } às { $time } ({ $tz }).
sms-rescheduled = Agendamento remarcado: { $event } agora é { $date } às { $time } ({ $tz }).
sms-reminder = Lembrete: { $event } começa a { $date } às { $time } ({ $tz }).

# Host SMS alerts. The dashboard link is appended when available.
sms-host-request = Novo pedido de marcação. Reveja-o no Agendas.pt.
sms-host-confirmed = Nova marcação confirmada no Agendas.pt.
sms-host-reminder = Um pedido de marcação continua à espera da sua decisão.
sms-host-cancelled = Uma marcação foi cancelada no Agendas.pt.
sms-host-rescheduled = Uma marcação mudou. Veja os detalhes no Agendas.pt.

# Shared labels used across the cancel / decline / approve / reschedule / claim flows

common-detail-guest = Convidado:
common-detail-reason = Motivo:
common-reason-optional = (opcional)
common-close-page = Pode fechar esta página.

# Cancel flow (booking_cancel_form.html, booking_cancelled_guest.html)

cancel-page-title = Cancelar marcação
cancel-heading = Cancelar marcação
cancel-subtitle = Está prestes a cancelar a sua marcação.
cancel-reason-label = Motivo
cancel-reason-placeholder-host = Indique ao anfitrião o motivo...
cancel-button = Cancelar marcação
cancelled-heading = Marcação cancelada
cancelled-subtitle = A sua marcação foi cancelada e o anfitrião foi notificado.

# Decline flow (booking_decline_form.html, booking_declined.html)

decline-page-title = Recusar marcação
decline-heading = Recusar marcação
decline-subtitle = Está prestes a recusar este pedido de marcação.
decline-reason-placeholder-guest = Indique ao convidado o motivo...
decline-button = Recusar marcação
declined-heading = Marcação recusada
declined-subtitle = A marcação foi recusada e o convidado foi notificado.

# Approve flow (booking_approve_form.html, booking_approved.html)

approve-page-title = Aprovar marcação
approve-heading = Aprovar marcação
approve-subtitle = Está prestes a aprovar este pedido de marcação.
approve-button = Aprovar marcação
approved-heading = Marcação aprovada
approved-subtitle = A marcação foi confirmada e foi enviado um e-mail de confirmação para { $email }.

# Claim flow (booking_claim_form.html, booking_claimed.html, booking_already_claimed.html)

claim-page-title = Reivindicar marcação
claim-heading = Reivindicar marcação
claim-subtitle = Está prestes a reivindicar esta marcação. Será adicionado como participante.
claim-assigned-to = Atribuído a:
claim-button = Reivindicar esta marcação
claimed-page-title = Marcação reivindicada
claimed-heading = Marcação reivindicada
claimed-subtitle = Reivindicou esta marcação. Foi enviado um convite de calendário para o seu e-mail.
already-claimed-page-title = Já reivindicada
already-claimed-heading = Já reivindicada
already-claimed-subtitle = Esta marcação já foi reivindicada por { $name }.

# Generic error page (booking_action_error.html)

action-error-page-title = Erro na ação da marcação

# Host-initiated reschedule (booking_host_reschedule.html)

host-resched-page-title = Reagendar marcação — Agendas.pt
host-resched-heading = Reagendar marcação
host-resched-subtitle = Isto irá enviar a { $guest } um e-mail a pedir que escolha um novo horário.
host-resched-currently = Atualmente:
host-resched-button = Enviar pedido de reagendamento
host-resched-cancel-link = Cancelar

# Guest reschedule confirmation (booking_reschedule_confirm.html)

resched-confirm-page-title = Confirmar reagendamento
resched-confirm-heading = Confirmar reagendamento
resched-confirm-subtitle = Está prestes a mover a sua marcação para um novo horário.
resched-was = Era:
resched-new = Novo:
resched-button = Confirmar reagendamento
resched-back-to-picker = Voltar ao seletor de horários

# Base layout chrome (templates/base.html)

base-loader-checking = A verificar disponibilidade
base-loader-please-wait = Aguarde, a carregar os dados de calendário mais recentes...
base-stop-impersonating = Parar de personificar
base-theme-toggle = Alternar tema
base-powered-by = Desenvolvido com

# Profile (templates/profile.html)

profile-pick-event-type-invite = Escolha o tipo de reunião que pretende marcar.
profile-no-event-type = Ainda não há reuniões disponíveis aqui — volte em breve.

duration-short-m = { $minutes } min
duration-short-h = { $hours } h
duration-short-hm = { $hours } h { $minutes } min
duration-long-m =
    { $minutes ->
        [one] { $minutes } minuto
       *[other] { $minutes } minutos
    }
duration-long-h =
    { $hours ->
        [one] { $hours } hora
       *[other] { $hours } horas
    }
duration-long-hm =
    { $hours ->
        [one] { $hours } hora
       *[other] { $hours } horas
    } { $minutes ->
        [one] { $minutes } minuto
       *[other] { $minutes } minutos
    }
duration-long-d =
    { $days ->
        [one] { $days } dia
       *[other] { $days } dias
    }
# Public landing pages (/u/{username}, /team/{slug}).
landing-with-one-of = com um de
faces-and-more = e mais { $count }
landing-with-everyone = com todos
landing-days-range = de { $first } a { $last }
landing-days-every = todos os dias
landing-on-request-hint = Cada pedido é confirmado manualmente antes de ficar marcado.
landing-how-it-works = Escolha um assunto e uma hora que lhe convenha, e receberá uma confirmação por e-mail.
landing-based-in = Localização: { $place }
landing-speaks = Fala { $languages }
landing-meetings = Reuniões
landing-hours-vary = Normalmente disponível { $days } (hora de { $zone }), com horas diferentes consoante o dia
landing-time-range = das %1 às %2
landing-time-range-next = das %1 às %2 do dia seguinte
landing-other-meetings = Outras reuniões
landing-hours-heading = Normalmente disponível, hora de { $zone }
landing-hours-heading-yours = Normalmente disponível, na sua hora
landing-hours-toggle = A minha hora
landing-hours-toggle-hint = Mostrar estas horas no seu fuso horário
landing-days-every-short = Todos os dias
landing-days-span = { $first } a { $last }
landing-host-confirms = O anfitrião confirma
list-and = { $first } e { $last }

# Month and weekday names + per-locale date format patterns.
# Used by server-side date formatters in src/i18n.rs.

common-month-1 = janeiro
common-month-2 = fevereiro
common-month-3 = março
common-month-4 = abril
common-month-5 = maio
common-month-6 = junho
common-month-7 = julho
common-month-8 = agosto
common-month-9 = setembro
common-month-10 = outubro
common-month-11 = novembro
common-month-12 = dezembro
common-month-short-1 = jan.
common-month-short-2 = fev.
common-month-short-3 = mar.
common-month-short-4 = abr.
common-month-short-5 = mai.
common-month-short-6 = jun.
common-month-short-7 = jul.
common-month-short-8 = ago.
common-month-short-9 = set.
common-month-short-10 = out.
common-month-short-11 = nov.
common-month-short-12 = dez.

common-weekday-long-mon = segunda-feira
common-weekday-long-tue = terça-feira
common-weekday-long-wed = quarta-feira
common-weekday-long-thu = quinta-feira
common-weekday-long-fri = sexta-feira
common-weekday-long-sat = sábado
common-weekday-long-sun = domingo

# Format patterns are parametric per locale to handle word order. Translators
# pick where each placeholder lands. Example outputs:
#   EN: April 2026  /  Tuesday, March 12, 2026
#   FR: avril 2026  /  mardi 12 mars 2026
#   ES: abril 2026  /  martes, 12 de marzo de 2026
common-format-month-year = { $month } { $year }
common-format-long-date = { $weekday }, { $day } de { $month } de { $year }
common-format-date = { $day } de { $month } de { $year }

# Email signatures and shared bits (src/email.rs)

email-signature = — Agendas.pt
email-action-reschedule = Reagendar
email-action-cancel-booking = Cancelar marcação

# Email: guest booking confirmation

# Kept to "event — date": Exchange titles the guest appointment after the
# email Subject header, not the ICS SUMMARY (#157).
email-confirm-subject = { $event } — { $date }
email-confirm-greeting = Olá { $name },
email-confirm-headline = A sua marcação foi confirmada!
email-confirm-ics-attached-plain = Segue em anexo um convite de calendário.
email-confirm-ics-attached-html = Segue em anexo a este e-mail um convite de calendário.
email-confirm-need-to-cancel = Precisa de cancelar? { $url }

# Email: guest reminder

email-reminder-subject = Lembrete: { $event } às { $time }
email-reminder-headline = A sua reunião está a aproximar-se.

# Email: guest cancellation

email-cancel-subject = Cancelado: { $event } — { $date }
email-cancel-headline-by-host = A sua marcação foi cancelada por { $host }.
email-cancel-headline-by-guest = A sua marcação foi cancelada.
email-cancel-ics-attached-plain = Segue em anexo um cancelamento de calendário.
email-cancel-ics-attached-html = Segue em anexo a este e-mail um cancelamento de calendário.

# Confirmation email: notice-window policy lines (src/email.rs)

email-confirm-cancel-notice = Nota: o cancelamento requer um aviso de pelo menos { $duration }.
email-confirm-reschedule-notice = Nota: o reagendamento requer um aviso de pelo menos { $duration }.

# Event type form: cancel/reschedule minimum notice (templates/event_type_form.html)

# Google Meet (templates/event_type_form.html, src/google_meet.rs)
event-type-form-location-google-meet = Google Meet (link gerado automaticamente)
event-type-form-location-google-meet-hint = Na confirmação é criado um link único do Google Meet, em nome do anfitrião atribuído. Todos os anfitriões (o próprio, ou cada membro elegível da equipa) têm de ter o Google Calendar ligado, com uma agenda de escrita selecionada.
google-meet-prereq-no-host = O Google Meet requer um anfitrião com o Google Calendar ligado.
google-meet-prereq-no-eligible = O Google Meet requer pelo menos um membro elegível da equipa com o Google Calendar ligado.
google-meet-prereq-missing = O Google Meet requer que todos os anfitriões tenham o Google Calendar ligado, com uma agenda de escrita selecionada. Ainda falta: { $names }. Ligue-os em Painel → Fontes de agenda.
google-meet-unavailable-title = O Google Meet não está disponível
google-meet-dynamic-group-unavailable = O anfitrião tem de ter o Google Calendar ligado, com uma agenda de escrita selecionada.

event-type-form-cancel-notice-label = Aviso mínimo para cancelar
event-type-form-reschedule-notice-label = Aviso mínimo para reagendar
event-type-form-notice-help = Deixe em branco para não haver restrição.
event-type-form-resources-label = Recursos necessários
event-type-form-resources-hint = Os horários só são oferecidos quando os recursos selecionados estão disponíveis, conforme o modo abaixo.
event-type-form-resources-mode-all = Todos os recursos selecionados devem estar livres
event-type-form-resources-mode-round-robin = Basta um recurso livre (fica atribuído ao agendamento)
event-type-form-notice-unit-minutes = minutos
event-type-form-notice-unit-hours = horas
event-type-form-notice-unit-days = dias
event-type-form-booking-horizon-label = Horizonte de agendamento
event-type-form-booking-horizon-help = Com quantos dias de antecedência os convidados podem agendar. Em branco para não limitar, 0 para apenas hoje.
event-type-form-bookable-range-label = Período disponível para marcação
event-type-form-bookable-from = de
event-type-form-bookable-until = até
event-type-form-bookable-range-help = Só estes dias podem ser marcados. Deixe em branco para não limitar. Use as exceções para outras horas em dias concretos.
event-type-form-bookable-range-past-warning = Este período já terminou. O tipo de evento deixou de aparecer publicamente.
event-type-form-bookable-range-too-far-warning = Este período começa daqui a mais de um ano. Os convidados só podem marcar com um ano de antecedência, no máximo, por isso as marcações abrem a { $date }.
event-type-form-bookable-range-horizon-warning = O horizonte de marcação termina antes do início deste período. Os convidados podem marcar a partir de { $date }.
event-type-form-bookable-range-bookings-outside =
    { $count ->
        [one] 1 marcação existente fica fora do período disponível para marcação.
       *[other] { $count } marcações existentes ficam fora do período disponível para marcação.
    }
event-type-form-bookable-range-bookings-link = Ver marcações
event-type-form-saved = Guardado.

# Booking confirmation: cancel/reschedule policy notices (templates/confirmed.html)

confirmed-cancel-notice-info = O cancelamento requer um aviso de pelo menos { $duration } antes da reunião.
confirmed-reschedule-notice-info = O reagendamento requer um aviso de pelo menos { $duration } antes da reunião.

# Booking action blocked page (templates/booking_action_blocked.html)

booking-blocked-title-cancel = Esta marcação já não pode ser cancelada online
booking-blocked-title-reschedule = Esta marcação já não pode ser reagendada online
booking-blocked-body = O anfitrião requer um aviso de pelo menos { $duration }. Se não puder comparecer, envie um e-mail diretamente para <a href="mailto:{ $host_email }">{ $host_email }</a>.

# Dashboard event types listing (templates/dashboard_event_types.html)

dashboard-event-types-copy = Copiar
dashboard-event-types-copied = Copiado!
dashboard-event-types-copy-title = Copiar link de agendamento
dashboard-event-types-copy-failed = Falha ao copiar

# Dashboard sidebar and shared chrome (templates/dashboard_base.html)

nav-section-scheduling = Agendamento
nav-overview = Visão geral
nav-event-types = Tipos de evento
nav-bookings = Agendamentos
nav-teams = Equipas
nav-section-shared-links = Links partilhados
nav-invite-links = Links de convite
nav-section-calendars = Agendas
nav-sources = Fontes
nav-section-personal = Pessoal
nav-settings = Perfil e definições
nav-troubleshoot = Diagnóstico
nav-section-admin = Administração
nav-admin-panel = Painel de administração
nav-sign-out = Terminar sessão
nav-release-notes = Ver as notas da versão
dash-skip-to-content = Saltar para o conteúdo
dash-open-menu = Abrir menu
dash-shortcuts-title = Atalhos de teclado
dash-shortcut-search = Pesquisar nesta página
dash-shortcut-new = Criar novo
dash-shortcut-save = Guardar o formulário
dash-shortcut-close = Fechar menus e janelas
dash-shortcut-help = Mostrar esta ajuda
dash-shortcut-go = Ir para { $page }
dash-shortcut-then = depois
dash-close = Fechar
dash-copied = Link copiado para a área de transferência
dash-copy-manual = Copie este link:
dash-confirm-again = Clique novamente para confirmar
dash-unsaved = Alterações por guardar
dash-no-matches = Nada corresponde à sua pesquisa.
dash-more-actions = Mais ações

# Timezone mismatch banner (templates/dashboard_base.html)

tz-banner-text = O fuso horário do seu navegador é { $detected }, mas o seu fuso de agendamento está definido como { $current }.
tz-banner-update = Atualizar
tz-banner-dismiss = Dispensar

# Markdown editor toolbar (templates/dashboard_base.html)

editor-link-prompt = Indique o URL:
editor-link-default-label = texto do link
editor-placeholder-text = texto
editor-nothing-to-preview = Nada para pré-visualizar

# Dashboard overview (templates/dashboard_overview.html)

overview-page-title = Painel
overview-avail-banner-body = O seu horário de trabalho predefinido foi definido de segunda a sexta, das 9h às 17h. Ele é usado quando outras pessoas o incluem em reuniões de grupo dinâmicas.
overview-avail-banner-cta = Reveja a sua disponibilidade
overview-dismiss = Dispensar
overview-step-connect-calendar = Ligar uma agenda
overview-step-first-event-type = Criar o seu primeiro tipo de evento
overview-pending-approval = À espera da sua decisão
overview-confirm = Aprovar
overview-decline = Recusar
overview-copy-link = Copiar link de marcação
overview-chart-title = Reuniões por semana
overview-chart-this-week = Esta semana
overview-chart-week-of = Semana de { $date }
overview-series-confirmed = Confirmadas
overview-series-pending = Pendentes
overview-series-cancelled = Canceladas ou recusadas
overview-view-data = Ver como tabela
overview-table-week = Semana
overview-types-title = Por tipo de reunião
overview-types-other = Outros tipos
overview-agenda-title = Próximas
overview-agenda-today = Hoje
overview-agenda-tomorrow = Amanhã
overview-agenda-join = Entrar
overview-agenda-empty = Não há reuniões nos próximos 14 dias. Partilhe o seu link de marcação para receber algumas.
overview-agenda-all = Todas as marcações
nav-main-label = Navegação principal
dash-shortcuts-short = Atalhos
dash-hint-to-decide = { $count } por decidir
dash-hint-failing = { $count } com falhas
common-format-day-date = { $weekday }, { $day } de { $month }
common-format-short-date = { $day } { $month }
bookings-summary = Próximas: { $upcoming }. À espera da sua decisão: { $pending }. Horas em { $tz }.
sources-state-failing = Com falhas
troubleshoot-previous-day = Dia anterior
troubleshoot-next-day = Dia seguinte
overview-new-meeting-type = Novo tipo de evento
overview-step-connect = Ligar
overview-step-create = Criar
overview-links-title = Os seus links de marcação
overview-open-calendar = Abrir a sua agenda
overview-week-title = Esta semana
overview-week-closed = fechado
overview-week-total = { $booked } marcadas
overview-week-short = S{ $week }
overview-time-range = das { $from } às { $to }
overview-until = até às { $time }
overview-expires = Expira { $when }
overview-received = Recebido { $when }
overview-until-start = Até ao início da reunião
overview-decision-time = Tempo para decidir
overview-urgent = Urgente
overview-guest-and-more = { $name } e mais { $count }
overview-greeting-night = Olá, { $name }
overview-greeting-morning = Bom dia, { $name }
overview-greeting-afternoon = Boa tarde, { $name }
overview-greeting-evening = Boa noite, { $name }
overview-mast-date = { $date }, semana { $week }
overview-sum-now = Está em reunião com { $guest } até às { $time }.
overview-sum-today = Hoje tem reunião com { $guest } às { $time }.
overview-sum-tomorrow = Amanhã tem reunião com { $guest } às { $time }.
overview-sum-later = A sua próxima reunião é com { $guest }, { $day }, às { $time }.
overview-sum-more-today = { $count ->
    [one] Depois, há mais uma reunião hoje.
   *[other] Depois, há mais { $count } reuniões hoje.
}
overview-sum-none = Não há nada marcado nos próximos 14 dias.
overview-sum-pending = { $count ->
    [one] Um pedido está à espera da sua resposta.
   *[other] { $count } pedidos estão à espera da sua resposta.
}
overview-sum-guests = { $count ->
    [one] { $name } e mais uma pessoa
   *[other] { $name } e mais { $count } pessoas
}
overview-hero-title = A seguir
overview-when-now = Agora, até às { $time }
overview-when-minutes = { $count ->
    [one] daqui a 1 minuto
   *[other] daqui a { $count } minutos
}
overview-when-hours = { $count ->
    [one] daqui a 1 hora
   *[other] daqui a { $count } horas
}
overview-when-today-night = hoje, mais logo à noite
overview-when-today-morning = hoje de manhã
overview-when-today-afternoon = hoje à tarde
overview-when-today-evening = hoje à noite
overview-when-tomorrow-night = amanhã de madrugada
overview-when-tomorrow-morning = amanhã de manhã
overview-when-tomorrow-afternoon = amanhã à tarde
overview-when-tomorrow-evening = amanhã à noite
overview-when-weekday-night = { $day } de madrugada
overview-when-weekday-morning = { $day } de manhã
overview-when-weekday-afternoon = { $day } à tarde
overview-when-weekday-evening = { $day } à noite
overview-when-days = { $count ->
    [one] daqui a 1 dia
   *[other] daqui a { $count } dias
}
overview-pulse-held = { $count ->
    [one] Uma reunião nos últimos 30 dias, { $time } com convidados.
   *[other] { $count } reuniões nos últimos 30 dias, { $time } com convidados.
}
overview-pulse-held-vs = { $count ->
    [one] Uma reunião nos últimos 30 dias, { $time } com convidados, contra { $prev } nos 30 dias anteriores.
   *[other] { $count } reuniões nos últimos 30 dias, { $time } com convidados, contra { $prev } nos 30 dias anteriores.
}
overview-pulse-booked = { $count ->
    [one] No mesmo período chegou uma nova marcação.
   *[other] No mesmo período chegaram { $count } novas marcações.
}
overview-pulse-booked-only = { $count ->
    [one] Nos últimos 30 dias chegou uma nova marcação.
   *[other] Nos últimos 30 dias chegaram { $count } novas marcações.
}
overview-links-page = A sua página
overview-agenda-nothing-else = Não há mais nada nos próximos 14 dias.
overview-setup-count = { $count ->
    [one] 1 coisa por configurar
   *[other] { $count } coisas por configurar
}
overview-ruler-booked = Marcado
overview-ruler-pending = À espera de decisão
overview-ruler-unavailable = Indisponível (a sua agenda)
overview-key-open = Aberto a marcações
overview-ruler-unreadable = Evento recorrente que o Agendas.pt não consegue ler
overview-ruler-unreadable-tip = Contado como ocupado por precaução. O diagnóstico mostra qual é o evento.
overview-figures-title = Últimos 30 dias

# Dashboard bookings (templates/dashboard_bookings.html)

bookings-page-title = Agendamentos
bookings-pending-approval = À espera da sua decisão
bookings-available-to-claim = Disponíveis para assumir
bookings-upcoming = Próximos agendamentos
bookings-guest-booked = Agendado pelo convidado:
bookings-resource = Recurso:
bookings-confirm = Aprovar
bookings-reschedule = Remarcar
bookings-decline = Recusar
bookings-claim = Assumir
bookings-badge-awaiting-reschedule = remarcação pendente
bookings-badge-writeback-failed = fora da sua agenda
bookings-writeback-failed-detail = Falha ao escrever na agenda: { $error }
bookings-cancel = Cancelar
bookings-reason-placeholder = Motivo (opcional)
bookings-confirm-cancel = Confirmar o cancelamento
bookings-back = Voltar
bookings-empty = Ainda não há agendamentos futuros.<br>Partilhe seus { $link } para que outras pessoas possam agendar consigo.
bookings-empty-link-label = links de tipos de evento
bookings-search-placeholder = Pesquisar convidados, e-mails ou reuniões
bookings-recent = Últimos 30 dias
bookings-cancelled = Canceladas, recusadas e expiradas

# Host notes on a booking (templates/booking_notes.html, bookings page, overview, host emails)

host-notes-title = Notas dos anfitriões
host-notes-hint = Visíveis para os anfitriões desta marcação, para um membro da equipa que a tenha reivindicado e para um administrador quando atua como um dos anfitriões. Nunca são mostradas ao convidado nem adicionadas ao convite ou ao evento da agenda.
host-notes-placeholder = Por exemplo: o que foi dito numa chamada, o que preparar.
host-notes-save = Guardar notas
host-notes-saved = Notas guardadas.
host-notes-too-long = As notas dos anfitriões podem ter, no máximo, { $max } caracteres.
host-notes-conflict = Estas notas foram alteradas depois de esta página ter sido aberta. A versão guardada aparece abaixo; se guardar novamente, é substituída pelo texto do campo.
host-notes-current = Versão guardada:
host-notes-last-edit = Última edição por { $name }, { $when }
host-notes-last-edit-anon = Última edição: { $when }
host-notes-edit = Editar a nota
host-notes-marker = Nota dos anfitriões
host-notes-cleared = (apagadas)
host-notes-last-edit-as = Última edição por { $name } (administrador, como { $host }), { $when }
dash-not-found-title = Não encontrado
dash-not-found-body = Esta página não existe, ou esta conta não tem acesso a ela.
host-notes-from-guest = Do convidado:
bookings-host-notes = Notas dos anfitriões:
email-detail-host-notes = Notas dos anfitriões:

# Dashboard teams listing (templates/dashboard_teams.html)

teams-page-title = Equipas
teams-heading = Equipas
teams-new = Nova
teams-badge-public = pública
teams-badge-private = privada
teams-settings = Definições
teams-view = Ver
teams-empty = Ainda não há equipas.
teams-empty-admin = { $link } para colaborar com sua equipa.
teams-empty-admin-link-label = Crie uma
teams-empty-member = As equipas são criadas pelos administradores. Peça a eles que criem uma e o adicionem como membro.
teams-subtitle = Pessoas que partilham reuniões, marcadas de forma rotativa ou com todos em conjunto.
teams-search-placeholder = Filtrar por nome ou link

# Dashboard invite links (templates/dashboard_internal.html)

invite-links-page-title = Links de convite
invite-links-heading = Links de convite
invite-links-new = Novo evento interno
invite-links-help = Gere links de agendamento de uso único para tipos de evento internos. Qualquer colega autenticado pode criar e partilhar links aqui.
invite-links-hosted-by = Organizado por { $host }
invite-links-get-link = Obter link
invite-links-invites = Convites
invite-links-empty = Ainda não há tipos de evento internos.<br>{ $link } com visibilidade «Interno» para que qualquer colega possa gerar links de agendamento.
invite-links-empty-link-label = Crie um tipo de evento
invite-links-js-generating = A gerar...
invite-links-js-copied = Copiado!
invite-links-js-error = Erro

teams-member-count =
    { $count ->
        [one] { $count } membro
       *[other] { $count } membros
    }

# Dashboard calendar sources (templates/dashboard_sources.html)

sources-page-title = Fontes de agenda
sources-heading = Fontes de agenda
sources-add = Adicionar
sources-last-sync = Última sincronização:
sources-sync-failing = A sincronização falha desde { $since } UTC: { $error }
sources-sync-check-password = O servidor de agenda recusou as suas credenciais. Escolha { $edit }, confirme o nome de utilizador e guarde a palavra-passe atual.
sources-sync = Sincronizar
sources-full-resync = Ressincronização completa
sources-full-resync-title = Limpar a cache e transferir novamente todos os eventos do servidor
sources-test = Testar
sources-reconnect = Voltar a ligar
sources-reconnect-title = Repetir o fluxo de consentimento do Google
sources-edit = Editar
sources-remove = Remover
sources-remove-confirm = Remover a fonte «{ $name }»? Isto apaga todos os eventos sincronizados a partir dela.
sources-no-write-calendar = Nenhuma agenda de escrita selecionada. Os agendamentos confirmados ficam no Agendas.pt e não são enviados para esta agenda. Escolha uma abaixo para ativar a escrita.
sources-write-calendar-read-only = A agenda onde as marcações são escritas passou a ser só de leitura, por isso as marcações não chegam até ela. Escolha abaixo uma agenda onde possa escrever.
sources-write-calendar-refused = Essa agenda não pode receber marcações: não é uma das agendas desta fonte, ou a conta não pode escrever nela. Escolha outra.
sources-microsoft-not-ready = O Agendas.pt ainda não terminou de ler esta agenda. Até lá, as suas páginas de marcação não mostram horas livres. Demora até cerca de um minuto depois de ligar; se demorar mais, o erro de sincronização acima indica o motivo.
sources-write-bookings-to = Escrever os agendamentos em:
sources-write-none = Nenhuma (não escrever)
sources-empty = Nenhuma fonte de agenda ligada. { $link } para verificar a disponibilidade.
sources-empty-link-label = Adicione uma
sources-subtitle = As agendas que o Agendas.pt lê para saber quando está ocupado, e onde escreve as novas marcações.
sources-never-synced = Nunca sincronizada
sources-calendars = Agendas
sources-calendars-synced = Agendas sincronizadas: { $synced } de { $total }
sources-no-calendar-synced = Nenhuma agenda desta fonte está sincronizada, por isso não bloqueia a sua disponibilidade. Use Agendas para escolher as que quer sincronizar.
source-calendars-setup-help = A ligação a { $name } funciona. Escolha as agendas que o Agendas.pt sincroniza: nada é transferido antes de guardar, e as agendas não assinaladas nunca bloqueiam a sua disponibilidade.
source-calendars-setup-save = Guardar e sincronizar
source-calendars-sync-new = Sincronizar também as agendas que apareçam mais tarde nesta fonte
source-calendars-page-title = Agendas a sincronizar
source-calendars-heading = Agendas a sincronizar
source-calendars-back = Voltar às fontes de agenda
source-calendars-help = Escolha as agendas de { $name } que o Agendas.pt sincroniza. As agendas não assinaladas nunca são transferidas e não bloqueiam a sua disponibilidade.
source-calendars-select-all = Selecionar todas
source-calendars-select-none = Desmarcar todas
source-calendars-write-badge = As marcações são escritas aqui
source-calendars-write-hint = As marcações confirmadas são escritas nesta agenda, quer esteja sincronizada quer não.
source-calendars-save = Guardar
source-calendars-saved = Guardado. As agendas agora assinaladas são transferidas na próxima sincronização; use Sincronizar na página das fontes para as transferir já.
source-calendars-empty = Ainda não foram encontradas agendas nesta fonte. Sincronize para as descobrir.

# Dashboard event types listing (templates/dashboard_event_types.html)

event-types-page-title = Tipos de evento
event-types-heading = Tipos de evento
event-types-new = Novo
event-types-badge-disabled = desativado
event-types-badge-internal = interno
event-types-badge-private = privado
event-types-badge-resources = recursos
event-types-badge-active = ativo
event-types-badge-expired = expirado
event-types-badge-range-from = a partir de { $date }
event-types-badge-range-until = até { $date }
event-types-send-invites = Enviar convites
event-types-mode-collective = coletivo
event-types-mode-round-robin = rotativo
event-types-edit = Editar
event-types-disable = Desativar
event-types-enable = Ativar
event-types-embed = Incorporar
event-types-overrides = Exceções
event-types-team-settings = Definições da equipa
event-types-invites = Convites
event-types-view-public = Ver a página pública
event-types-view-page = Ver a página
event-types-delete = Eliminar
event-types-delete-confirm = Eliminar o tipo de evento «{ $title }»? Esta ação não pode ser desfeita.
event-types-duplicate = Duplicar
event-types-duplicate-title = { $title } (cópia)
event-types-empty = Ainda não há tipos de evento. { $link } para começar a aceitar agendamentos.
event-types-empty-link-label = Crie um
event-types-subtitle = As reuniões que as pessoas podem marcar consigo. Copie um link, ou incorpore-o no seu site.
event-types-search-placeholder = Filtrar por título ou link
event-types-switch-label = A aceitar marcações

# Markdown editor toolbar (templates/settings.html, templates/team_form.html)

editor-bold = Negrito (Ctrl+B)
editor-italic = Itálico (Ctrl+I)
editor-strikethrough = Rasurado
editor-code = Código embutido
editor-link = Inserir link (Ctrl+K)
editor-toggle-preview = Mostrar ou ocultar a pré-visualização
editor-preview = Pré-visualização

# Host notification settings and phone verification
host-settings-heading = Notificações de marcações
host-settings-help = Escolha como quer ser avisado das suas marcações. Estas definições só afetam as suas notificações.
host-settings-event = Atividade das marcações
host-settings-email = E-mail
host-settings-sms = SMS
host-settings-request = Pedido de aprovação
host-settings-confirmed = Marcação confirmada automaticamente
host-settings-reminder = Lembretes de pedidos pendentes
host-settings-cancelled = Marcação cancelada
host-settings-rescheduled = Marcação reagendada
host-settings-quiet = Os lembretes por SMS não são enviados entre as 21:00 e as 08:00 no fuso horário do seu perfil. Os outros alertas por SMS podem chegar a qualquer hora.
host-settings-unavailable = Os SMS não estão disponíveis para a sua conta.
host-settings-phone = Número de telemóvel
host-settings-send = Enviar código de verificação
host-settings-code = Código de seis dígitos
host-settings-verify = Verificar número
host-settings-verified-number = Número verificado terminado em { $digits }
host-settings-remove = Remover o número e desativar os SMS
host-settings-reset = Cancelar a verificação
host-settings-save = Guardar as definições de notificações
host-settings-saved = Definições de notificações guardadas.
host-settings-sent = Código enviado. Expira dentro de 10 minutos.
host-settings-verified = Número verificado. Escolha os alertas por SMS e guarde.
host-settings-removed = Número removido. Os alertas por SMS estão desativados.
host-settings-invalid = Introduza um número de telemóvel válido, com o indicativo do país.
host-settings-expired = O código está errado ou expirou. Confirme o código ou peça um novo.
host-settings-limited = Espere pelo menos um minuto entre códigos. Pode pedir até cinco por hora.
host-settings-stale = O seu número de telemóvel mudou. Confirme as definições e tente de novo.
host-settings-failed = Não foi possível enviar o código. Tente mais tarde.
host-settings-text = O seu código Agendas.pt é { $code }. Válido 10 minutos. Não o partilhe.

# Profile and settings (templates/settings.html)

settings-page-title = Definições
settings-heading = Perfil e definições
settings-subtitle = O seu perfil público, idioma, fuso horário e horário de trabalho predefinido.
settings-public-page-label = A sua página de agendamento pública
settings-copy = Copiar
settings-copied = Copiado!
settings-open = Abrir
settings-avatar = Avatar
settings-upload = Carregar
settings-remove = Remover
settings-display-name = Nome de apresentação
settings-display-name-placeholder = O seu nome
settings-username = Nome de utilizador
settings-username-hint = (usado na o seu URL de agendamento)
settings-username-pattern-title = Apenas letras minúsculas, números e hifens
settings-username-help = A sua página de agendamento pública:
settings-title = Cargo
settings-title-placeholder = ex.: Engenheira de software, Gestora de produto
settings-title-help = Aparece no seu perfil público e na barra lateral.
settings-bio = Biografia
settings-bio-placeholder = Fale um pouco sobre si...
settings-bio-help = Aparece na sua página de agendamento pública. Aceita **negrito**, *itálico*, ~~rasurado~~, `código` e [links](url).
settings-booking-email = E-mail de agendamento
settings-booking-email-help = Este endereço aparecerá nas suas páginas de agendamento públicas e nas notificações por e-mail. Deixe em branco para usar o e-mail de acesso.
settings-booking-email-warning = Verifique se este endereço existe no seu fornecedor de e-mail. Caso contrário, as notificações não serão entregues.
settings-timezone = Fuso horário
settings-timezone-help = As suas regras de disponibilidade e horários de agendamento são calculados neste fuso horário.
settings-language = Idioma
settings-language-auto = Automático (idioma do navegador)
settings-language-help = Escolha um idioma para a interface, ou deixe em Automático para seguir a definição do navegador.
settings-public-page-language = Idioma das páginas públicas de marcação
settings-public-page-language-visitor = O idioma de cada visitante
settings-public-page-language-host = Sempre o meu idioma
settings-public-page-language-help = Idioma do seu perfil público, das suas páginas de marcação e dos e-mails que os seus convidados recebem. «Sempre o meu idioma» usa o idioma escolhido acima.
settings-error-public-page-language = Escolha um idioma válido para as páginas públicas de marcação.
settings-dynamic-group = Permitir que outras pessoas me incluam em links de grupo dinâmicos
settings-dynamic-group-help = Quando ativado, outros utilizadores podem criar URLs de reunião coletiva improvisadas que o incluem (ex.: { $example }).
settings-lend-resource = Emprestar o meu acesso à agenda para reservas de recursos
settings-lend-resource-help = Quando um agendamento precisar reservar um recurso partilhado (laboratório de demonstração, sala de reunião) no qual sua conta de agenda pode escrever, permita que o Agendas.pt use suas credenciais guardadas para essa escrita.
settings-default-availability = Disponibilidade predefinida
settings-default-availability-help = O seu horário de trabalho predefinido. Usado nos links de grupo dinâmicos quando outras pessoas o incluem numa reunião.
settings-copy-to-all = Copiar para todos os dias
settings-copy-to-all-title = Copiar os períodos do primeiro dia ativado para todos os outros dias ativados
settings-add-window = Adicionar um período
settings-remove-window = Remover o período
settings-save = Guardar as definições
settings-appearance = Aparência
settings-card-profile = Perfil
settings-card-languages = Idiomas
settings-theme-system = Sistema
settings-theme-light = Claro
settings-theme-dark = Escuro

# Sign in (templates/auth/login.html)

login-page-title = Iniciar sessão
login-heading = Iniciar sessão
login-subtitle = Inicie sessão na sua conta Agendas.pt
login-sso = Iniciar sessão com SSO
login-or = ou
login-email = E-mail
login-password = Palavra-passe
login-submit = Iniciar sessão com e-mail
login-no-account = Ainda não tem uma conta? { $link }
login-register-link = Registe-se

# Registration (templates/auth/register.html)

register-page-title = Registo
register-heading = Criar uma conta
register-subtitle = Registe uma nova conta Agendas.pt
register-domains-limited = O registo está limitado a: { $domains }
register-name = Nome
register-name-placeholder = O seu nome
register-email = E-mail
register-password = Palavra-passe
register-password-hint = (mín. 12 caracteres)
register-submit = Criar uma conta
register-have-account = Já tem uma conta? { $link }
register-signin-link = Inicie sessão

# Authentication errors (src/auth.rs)

auth-error-rate-limited = Demasiadas tentativas de login. Por favor, tente novamente mais tarde.
auth-error-invalid-credentials = E-mail ou palavra-passe inválidos
auth-error-internal = Erro interno
auth-error-registration-disabled = O registo está desativado.
auth-error-name-length = O nome deve ter entre 1 e 255 caracteres
auth-error-email-length = O e-mail deve ter entre 1 e 255 caracteres
auth-error-email-invalid = Indique, por favor, um endereço de e-mail válido
auth-error-email-domain = Domínio de e-mail não permitido
auth-error-password-length = A palavra-passe deve ter pelo menos 12 caracteres
auth-error-email-taken = Este e-mail já está registado
auth-sso-linked-elsewhere = Já existe uma conta com este endereço de e-mail associada a outra identidade SSO. Contacte um administrador.
auth-sso-local-mfa = Já existe uma conta com este endereço de e-mail que usa autenticação de dois fatores, por isso não pode ser associada automaticamente ao SSO. Contacte um administrador.
auth-sso-no-account = Não existe nenhuma conta com este endereço de e-mail, e as contas novas não são criadas automaticamente. Contacte um administrador.
auth-sso-unverified = O seu fornecedor de identidade não verificou o seu endereço de e-mail. Peça a um administrador que o verifique no fornecedor e tente novamente.
auth-sso-no-email = O seu fornecedor de identidade não enviou nenhum endereço de e-mail. Peça a um administrador que o partilhe com o Agendas.pt e tente novamente.
auth-error-create-failed = Não foi possível criar a conta

# Calendar source test and write-back setup (templates/source_test.html, templates/source_write_setup.html)

source-test-page-title = Fonte de agenda
source-test-sync-heading = Sincronização: { $name }
source-test-heading = Teste de ligação
source-write-page-title = Configurar a escrita na agenda
source-write-back = Voltar ao painel
source-write-heading = Onde os agendamentos devem ser gravados?
source-write-help = Quando alguém agendar uma reunião consigo, o Agendas.pt pode criar o evento automaticamente na sua agenda. Escolha em qual agenda escrever os agendamentos de { $name }.
source-write-save = Guardar
source-write-skip = Ignorar por agora
source-write-sync-results = Resultados da sincronização

source-write-event-count =
    { $count ->
        [one] { $count } evento
       *[other] { $count } eventos
    }

# Date overrides (templates/overrides.html)

overrides-page-title = Exceções por data
overrides-heading = Exceções por data
overrides-back-teams = Voltar às equipas
overrides-back-event-types = Voltar aos tipos de evento
overrides-intro = Adicione exceções para datas específicas em { $title }
overrides-add-heading = Adicionar uma exceção
overrides-date = Data
overrides-type = Tipo de exceção
overrides-type-blocked = Bloquear o dia inteiro
overrides-type-custom = Horário personalizado
overrides-start-time = Hora de início
overrides-end-time = Hora de fim
overrides-add-submit = Adicionar a exceção
overrides-existing = Exceções existentes
overrides-badge-blocked = bloqueada
overrides-badge-custom = horário personalizado
overrides-delete = Eliminar
overrides-delete-confirm = Eliminar esta exceção?
overrides-empty = Ainda não há exceções por data.<br>Use o formulário acima para bloquear datas específicas (feriados, folgas) ou definir um horário personalizado.

# Public team page (templates/team_profile.html)

team-profile-subtitle = Escolha um tipo de evento para agendar um horário.
team-profile-empty = Ainda não há tipos de evento disponíveis.

# Availability troubleshoot (templates/troubleshoot.html, src/web/mod.rs)

troubleshoot-page-title = Diagnóstico
troubleshoot-empty = Nenhum tipo de evento encontrado. { $link } para começar a diagnosticar a disponibilidade.
troubleshoot-empty-link-label = Crie um
troubleshoot-subtitle = Veja por que razão os horários de { $title } estão disponíveis ou bloqueados
troubleshoot-buffer-before = { $duration } de intervalo antes
troubleshoot-buffer-after = { $duration } de intervalo depois
troubleshoot-min-notice = { $duration } de antecedência
troubleshoot-blocked-override = Bloqueado por uma exceção de data (folga)
troubleshoot-custom-hours-active = Exceção de horário personalizado ativa (substitui as regras semanais)
troubleshoot-microsoft-not-ready = A sua agenda Microsoft ainda não terminou a primeira sincronização: até lá, todas as horas aparecem como ocupadas. Consulte Fontes de agenda.
troubleshoot-legend-available = Disponível
troubleshoot-legend-calendar-event = Evento da agenda
troubleshoot-legend-booking = Agendamento
troubleshoot-legend-resource = Recurso ocupado
troubleshoot-legend-outside = Fora do horário
troubleshoot-legend-buffer = Intervalo / antecedência mínima
troubleshoot-blocked-slots = Horários bloqueados
troubleshoot-none-date-blocked = Esta data está bloqueada por uma exceção de disponibilidade (folga). Nenhum horário disponível.
troubleshoot-none-custom-hours = Há uma exceção de horário personalizado ativa, mas nenhum período corresponde. Verifique as definições da exceção.
troubleshoot-none-no-rules = Não há regras de disponibilidade para este dia da semana. Este tipo de evento não pode ser agendado em { $date }.
troubleshoot-none-all-bookable = Nenhum horário bloqueado dentro do período de disponibilidade. Todos os horários podem ser agendados.
troubleshoot-label-outside = Fora da disponibilidade
troubleshoot-label-available = Disponível
troubleshoot-label-min-notice = Aviso mínimo ({ $duration })
troubleshoot-label-beyond-horizon = Além do horizonte de agendamento ({ $days } dias)
troubleshoot-label-outside-date-range = Fora do período disponível para marcação
troubleshoot-label-buffer = Intervalo ({ $duration })
troubleshoot-label-resource-busy = Recurso ocupado: { $names }
troubleshoot-detail-around = Em torno de: { $label }
troubleshoot-detail-around-booking = Em torno do agendamento de { $guest }
troubleshoot-reason-calendar-event = Evento da agenda: { $label }
troubleshoot-reason-booking = Agendamento: { $label }

# Invite management (templates/invite_form.html)

invites-heading = Convites
invites-back-teams = Voltar às equipas
invites-back-event-types = Voltar aos tipos de evento
invites-intro = Envie links de convite para { $title }
invites-capped = <strong>A entrada foi limitada a { $max } destinatários por envio.</strong> Envie o resto num novo envio.
invites-failed-hint = Consulte os registos do servidor para mais detalhes.
invites-quick-link = Link rápido
invites-quick-link-help = Gere um link de uso único e copie-o para a área de transferência.
invites-get-link = Obter link
invites-or-email = Ou enviar por e-mail
invites-recipients = Destinatários
invites-recipients-hint = (um e-mail por linha, no máximo { $max })
invites-message = Mensagem pessoal
invites-message-hint = (opcional, enviada a todos os destinatários)
invites-message-placeholder = Gostava de lhe mostrar uma demonstração...
invites-expires-in = Expira em
invites-expires-days = { $days } dias
invites-expires-never = Nunca
invites-allow-multiple = Permitir vários agendamentos por destinatário
invites-send = Enviar os convites
invites-sent-heading = Convites enviados
invites-badge-expired = expirado
invites-badge-used = usado
invites-badge-active = ativo
invites-sent-by = Enviado por { $name }
invites-uses = { $used }/{ $max } usos
invites-expires-at = Expira em { $date }
invites-copy-link = Copiar o link
invites-delete = Eliminar
invites-delete-confirm = Eliminar este convite?
invites-empty = Ainda não há convites enviados. Use o formulário acima para enviar a alguém um link de agendamento.
invites-js-generating = A gerar...
invites-js-copied = Copiado!
invites-js-error = Erro

invites-sent-count =
    { $count ->
        [one] { $count } convite enviado.
       *[other] { $count } convites enviados.
    }

invites-skipped-invalid =
    { $count ->
        [one] { $count } linha inválida ignorada:
       *[other] { $count } linhas inválidas ignoradas:
    }

invites-skipped-duplicate =
    { $count ->
        [one] { $count } linha duplicada ignorada:
       *[other] { $count } linhas duplicadas ignoradas:
    }

invites-failed =
    { $count ->
        [one] { $count } convite falhou (BD ou SMTP):
       *[other] { $count } convites falharam (BD ou SMTP):
    }

# Calendar source form (templates/source_form.html)

source-form-title-edit = Editar a fonte de agenda
source-form-title-add = Adicionar uma agenda
source-form-heading-edit = Editar a fonte de agenda
source-form-heading-add = Ligar uma agenda
source-form-subtitle-edit = Atualize a ligação. Deixe a palavra-passe em branco para manter a atual. Depois de alterar o URL ou o utilizador, execute uma sincronização para atualizar a lista de agendas detetadas.
source-form-subtitle-add = Ligue um servidor CalDAV ou o Microsoft Exchange (EWS) para que o Agendas.pt possa verificar a disponibilidade quando alguém agendar.
source-form-server-title = Servidor CalDAV ou Exchange
source-form-backend = Backend
source-form-preset = Predefinição
source-form-connect-google = Ligar ao Google
source-form-google-unavailable = O Google Calendar não está disponível. Fale com a administração.
source-form-name = Nome de apresentação
source-form-name-placeholder = A minha agenda
source-form-url-caldav = URL do CalDAV
source-form-url-ews = URL do endpoint EWS
source-form-username = Utilizador
source-form-password = Palavra-passe
source-form-password-keep = Deixe em branco para manter a atual
source-form-password-placeholder = Palavra-passe de aplicação ou palavra-passe da conta
source-form-skip-test = Ignorar o teste de ligação
source-form-skip-test-help = Use isto se o teste ficar preso (acontece em algumas instalações do BlueMind ou do Zimbra). Pode testar a ligação mais tarde.
source-form-save = Guardar as alterações
source-form-add = Adicionar a fonte de agenda
source-form-help-google-configured = Clique no botão abaixo para autorizar o Agendas.pt a aceder ao seu Google Calendar.
source-form-help-google-unconfigured = A integração com o Google Calendar ainda não foi configurada. Peça à administração que configure as credenciais OAuth2 do Google no painel de administração.

# Calendar source form: provider help (templates/source_form.html)

source-form-help-bluemind = <strong>BlueMind</strong> — Use o endpoint DAV do seu servidor BlueMind.<br> Normalmente: <code>https://mail.yourcompany.com/dav/</code><br> O utilizador é o seu <strong>endereço de e-mail</strong> (ex.: <code>alice@yourcompany.com</code>), não apenas o nome de login.<br> Se o teste de ligação ficar preso, marque «Ignorar o teste de ligação» e sincronize diretamente.
source-form-help-nextcloud = <strong>Nextcloud</strong> — Use a raiz WebDAV, não o URL de uma agenda específica.<br> Normalmente: <code>https://cloud.example.com/remote.php/dav</code>
source-form-help-fastmail = <strong>Fastmail</strong> — Use o seu endereço completo no caminho do URL.<br> Exemplo: <code>https://caldav.fastmail.com/dav/calendars/user/you@fastmail.com/</code><br> Use uma palavra-passe de aplicação (Settings &rarr; Privacy &amp; Security &rarr; Integrations).
source-form-help-icloud = <strong>iCloud</strong> — Use <code>https://caldav.icloud.com/</code><br> É precisa uma palavra-passe de aplicação de <a href="https://appleid.apple.com" target="_blank" style="color: var(--accent);">appleid.apple.com</a> (Segurança &rarr; Palavras-passe de aplicação).
source-form-help-zimbra = <strong>Zimbra</strong> — Use o endpoint DAV do seu servidor Zimbra.<br> Normalmente: <code>https://mail.example.com/dav/</code>
source-form-help-sogo = <strong>SOGo</strong> — Use o endpoint DAV do SOGo.<br> Normalmente: <code>https://mail.example.com/SOGo/dav/</code>
source-form-help-radicale = <strong>Radicale</strong> — Use o URL raiz do servidor.<br> Normalmente: <code>https://cal.example.com/</code>
source-form-help-baikal = <strong>Baikal</strong>: use o endpoint DAV do seu servidor Baikal.<br> Normalmente: <code>https://cal.example.com/dav.php/</code>
source-form-help-exchange = <strong>Microsoft Exchange (EWS)</strong>. Use o endpoint SOAP:<br> <code>https://mail.example.com/EWS/Exchange.asmx</code><br> O utilizador é o endereço da caixa de correio; a palavra-passe precisa aceitar HTTP Basic sobre TLS (ative numa caixa de serviço se o seu tenant desativou o Basic).<br> Escolha também <strong>Microsoft Exchange (EWS)</strong> no menu Backend acima.
source-form-help-google = <strong>Google Calendar</strong>: ligação via OAuth2. Não é preciso palavra-passe.<br>
source-form-help-other = Indique o <strong>URL de raiz DAV</strong> do seu servidor CalDAV, não o de uma agenda específica nem um link público.<br> O Agendas.pt descobrirá as suas agendas automaticamente via PROPFIND (RFC 4791).
source-form-help-kerio = <strong>Kerio Connect</strong>: use o endpoint CalDAV do seu servidor Kerio Connect.<br> Normalmente: <code>https://mail.example.com/caldav/</code><br> O Kerio lista todas as agendas que subscreve. Depois de adicionar a fonte, escolha as que quer sincronizar no botão <em>Agendas</em>.

# Markdown editor toolbar, short labels (templates/team_form.html, templates/team_settings.html)

editor-bold-short = Negrito
editor-italic-short = Itálico
editor-link-short = Inserir link

# Team creation (templates/team_form.html)

team-form-heading = Nova equipa
team-form-name = Nome da equipa
team-form-name-placeholder = Engenharia
team-form-slug = Identificador
team-form-slug-hint = (identificador compatível com URL)
team-form-slug-pattern-title = Apenas letras minúsculas, números e hifens
team-form-description = Descrição
team-form-optional = (opcional)
team-form-description-placeholder = Do que esta equipa se ocupa...
team-form-description-help = Aparece na página da equipa. Aceita **negrito**, *itálico* e [links](url).
team-form-visibility = Visibilidade
team-form-public = Pública
team-form-private = Privada
team-form-visibility-help = Equipas privadas recebem um token de convite para partilhar. As públicas aparecem na página de perfil da equipa.
team-form-members = Membros
team-form-members-help = Será adicionado automaticamente como administrador da equipa. Adicione utilizadores específicos ou vincule grupos OIDC.
team-form-search-placeholder = Procurar utilizadores ou grupos...
team-form-search-users = Utilizadores
team-form-search-groups = Grupos OIDC
team-form-you = (o próprio)
team-form-submit = Criar a equipa

# Team settings (templates/team_settings.html)

team-settings-page-title = Definições
team-settings-subtitle = Definições da equipa: os administradores da equipa podem editá-las.
team-settings-public-url = URL público
team-settings-public-url-help = Qualquer pessoa pode agendar por este link.
team-settings-invite-link = Link de convite
team-settings-invite-link-help = Partilhe este link para dar acesso à página de agendamento desta equipa privada.
team-settings-avatar = Avatar da equipa
team-settings-profile = Perfil
team-settings-description-placeholder = Fale sobre esta equipa...
team-settings-description-help = Aparece na página de agendamento pública da equipa. Aceita **negrito**, *itálico* e [links](url).
team-settings-visibility-help = Equipas públicas aparecem na página de perfil da equipa. As privadas exigem um link de convite.
team-settings-members-help = Faça a gestão de quem faz parte desta equipa. Adicione utilizadores específicos ou vincule grupos OIDC para sincronização automática.
team-settings-time-off-help = Ausências previstas dos membros, no seu fuso horário, { $timezone }. As notas deles continuam privadas.
team-settings-role-member = Membro
team-settings-role-admin = Administrador
team-settings-oidc-group = Grupo OIDC
team-settings-remove = Remover
team-settings-save = Guardar as alterações
team-settings-danger-zone = Zona de perigo
team-settings-danger-help = Eliminar esta equipa permanentemente. Os tipos de evento serão desvinculados, não eliminados. Esta ação não pode ser desfeita.
team-settings-delete = Eliminar esta equipa
team-settings-delete-confirm = Eliminar a equipa «{ $name }»? Esta ação não pode ser desfeita.

# Event type form (templates/event_type_form.html)

etf-heading-edit = Editar o tipo de evento
etf-heading-new = Novo tipo de evento
etf-disabled-banner = Este tipo de evento está desativado, por isso ainda ninguém o pode marcar.
etf-team = Equipa
etf-team-hint = (opcional: deixe em branco para um tipo de evento pessoal)
etf-team-personal = Pessoal
etf-scheduling-mode = Modo de atribuição
etf-mode-round-robin = Rotativo: atribuir a um membro disponível
etf-mode-collective = Coletivo: todos os membros precisam estar disponíveis
etf-scheduling-mode-help = «Rotativo» atribui o agendamento a um membro disponível (primeiro o menos ocupado). «Coletivo» exige que todos os membros estejam livres ao mesmo tempo.
etf-title = Título
etf-title-placeholder = Conversa inicial de 30 min
etf-slug = Identificador
etf-slug-placeholder = gerado a partir do título
etf-description-placeholder = Uma conversa rápida de apresentação para falar sobre...
etf-description-help = Aparece na página de agendamento. Aceita **negrito**, *itálico* e [links](url).
etf-include-description-in-calendar = Incluir a descrição do tipo de evento nos convites de agenda
etf-location = Local
etf-location-link = Videochamada (URL fixa)
etf-location-jitsi = Jitsi (sala gerada automaticamente)
etf-location-webhook = Webhook (fornecedor próprio)
etf-location-phone = Telefone
etf-location-in-person = Presencial
etf-location-custom = Personalizado
etf-location-details = Detalhes
etf-location-details-placeholder = https://meet.example.com/minha-sala
etf-pattern-placeholder = Deixe em branco para usar a predefinição da organização
etf-duration = Duração (minutos)
etf-slot-interval = Intervalo entre horários (minutos)
etf-slot-interval-placeholder = Igual à duração
etf-slot-interval-help = De quanto em quanto tempo os horários começam. Deixe em branco para acompanhar a duração.
etf-required-members = Membros necessários
etf-required-members-help = Todos os membros marcados precisam estar livres para que um horário seja oferecido. Desmarque quem quiser deixar de fora (a disponibilidade dessa pessoa será ignorada).
etf-member-priority = Prioridade dos membros
etf-member-priority-help = Membros com prioridade mais alta recebem os agendamentos primeiro, quando disponíveis. Com a mesma prioridade, o equilíbrio segue os agendamentos recentes.
etf-member-timezone-title = Fuso horário do membro. O horário de trabalho pessoal dele é interpretado neste fuso.
etf-priority-high = Alta
etf-priority-medium = Média
etf-priority-low = Baixa
etf-section-availability = Disponibilidade
etf-timezone-help = Os horários abaixo são interpretados neste fuso. Em tipos de evento de equipa, escolha o fuso de trabalho da equipa (não necessariamente o de quem criou).
etf-reset-default = Repor as minhas predefinições
etf-reset-default-title = Substituir estes horários pela disponibilidade predefinida do seu perfil
etf-availability-prefilled = Preenchido a partir da sua { $link }. Pode alterá-lo aqui para este tipo de evento.
etf-availability-prefilled-link = disponibilidade predefinida
etf-section-buffers = Intervalos e antecedência
etf-buffer-before = Intervalo antes (min)
etf-buffer-after = Intervalo depois (min)
etf-min-notice = Antecedência mínima
etf-min-notice-help = Com quanta antecedência é preciso agendar.
etf-section-limits = Limites de agendamento
etf-first-slot-only = Um horário por dia
etf-first-slot-only-help = Mostrar apenas o primeiro horário disponível de cada dia.
etf-freq-limit = Limitar a frequência de agendamentos
etf-freq-limit-help = Limitar quantas vezes este evento pode ser agendado por período.
etf-add-limit = Adicionar um limite
etf-section-options = Opções de agendamento
etf-requires-confirmation = Exige confirmação
etf-requires-confirmation-help = Os agendamentos ficarão pendentes até os aprovar no painel.
etf-sms = Notificações por SMS
etf-sms-off = Desativadas, sem pedir telefone
etf-sms-optional = Opcional, os convidados podem deixar um número
etf-sms-required = Obrigatório, os convidados precisam deixar um número
etf-sms-help = Envia um SMS ao convidado, além do e-mail, quando o agendamento é confirmado, remarcado, cancelado ou está prestes a começar. Quem deixar o campo em branco simplesmente não recebe SMS. Requer um gateway de SMS no { $link }.
etf-admin-panel-link = painel de administração
etf-additional-guests = Convidados adicionais
etf-guests-none = Os convidados não podem adicionar outras pessoas
etf-additional-guests-help = Permitir que quem agenda convide outros participantes, que receberão o convite da agenda.
etf-default-view = Vista predefinida da agenda
etf-view-month = Mês: grelha de calendário com lista de horários
etf-view-week = Semana: colunas de 7 dias com os horários
etf-view-column = Coluna: dias em lista com os horários
etf-view-week-short = semanal
etf-view-column-short = de coluna
etf-default-view-help = A vista que os convidados veem primeiro. Podem mudar quando quiserem.
etf-conflict-calendars = Agendas para conflitos
etf-conflict-calendars-help = Escolha as agendas a verificar para detetar conflitos. Se não escolher nenhuma, são verificadas as suas agendas ocupadas, o que deixa de fora as agendas que os colegas partilharam consigo: escolha todas as agendas que devem bloquear, as partilhadas incluídas.
etf-no-resources = Ainda não há recursos partilhados configurados. Adicione um (laboratório de demonstração, sala de reunião) no { $link } para exigi-lo aqui.
etf-section-access = Acesso e notificações
etf-visibility-public = Público: visível no seu perfil
etf-visibility-internal = Interno: qualquer colega pode gerar links de convite
etf-visibility-private = Privado: apenas por link de convite
etf-visibility-help = Define quem pode ver e agendar este tipo de evento.
etf-vis-internal = Interno
etf-reminder = Lembrete do agendamento
etf-reminder-none = Sem lembrete
etf-reminder-help = Enviar um e-mail de lembrete para si e para o convidado antes da reunião.
etf-guest-footer = Rodapé do e-mail
etf-guest-footer-placeholder = p. ex.: Dúvidas? Telefone: +351 912 345 678
etf-guest-footer-help = Acrescentado no fim de cada e-mail que o convidado recebe sobre esta marcação, em todos os idiomas. Substitui o rodapé predefinido pelo administrador. Apenas negrito, itálico e links.
etf-dynamic-group = Link de grupo dinâmico
etf-dynamic-group-help = Crie um link de reunião improvisado que verifica a sua disponibilidade e a de outros utilizadores.
etf-dynamic-group-search = Procure um utilizador para adicionar...
etf-dynamic-group-note = Só aparecem os utilizadores que permitem links de grupo dinâmicos.
etf-dynamic-group-url = URL do link de grupo
etf-watcher-teams = Equipas observadoras
etf-watcher-teams-help = As equipas selecionadas serão avisadas a cada agendamento. Os seus membros podem assumir um agendamento para participar dele.
etf-watcher-team-locked = Não é uma das suas equipas, por isso continua associada
etf-watcher-team-private = Uma equipa privada
etf-save = Guardar as alterações
etf-create = Criar o tipo de evento
etf-js-loading = A carregar...
etf-js-no-default = Nenhuma predefinição definida
etf-js-reset-done = Reposto!
etf-js-error = Erro
etf-js-remove-limit = Remover o limite
etf-period-day = Por dia
etf-period-week = Por semana
etf-period-month = Por mês
etf-period-year = Por ano

# Event type form: runtime summary hints (templates/event_type_form.html)

# %1 and %2 are substituted client-side; the values are only known once a field is edited.

etf-hint-no-days = Nenhum dia definido
etf-hint-every-day = Todos os dias
etf-fmt-day-one = %1 dia
etf-fmt-day-other = %1 dias
etf-fmt-hours = %1 h
etf-fmt-minutes = %1 min
etf-hint-buffer-both = %1 min antes, %2 min depois
etf-hint-buffer-before = %1 min de intervalo antes
etf-hint-buffer-after = %1 min de intervalo depois
etf-hint-notice = %1 de antecedência
etf-hint-no-buffers = Sem intervalos, pode agendar a qualquer hora
etf-hint-max = Máx. %1
etf-hint-period-day = /dia
etf-hint-period-week = /semana
etf-hint-period-month = /mês
etf-hint-period-year = /ano
etf-hint-no-limits = Sem limites
etf-hint-confirmation-required = Exige confirmação
etf-hint-auto-confirmed = Confirmação automática
etf-hint-extra-guests-one = até %1 convidado a mais
etf-hint-extra-guests-other = até %1 convidados a mais
etf-hint-view = vista %1
etf-hint-reminder = lembrete %1 antes
etf-hint-no-reminder = sem lembrete

etf-guests-up-to =
    { $count ->
        [one] Até { $count } convidado adicional
       *[other] Até { $count } convidados adicionais
    }

etf-reminder-hours =
    { $count ->
        [one] { $count } hora antes
       *[other] { $count } horas antes
    }

etf-reminder-days =
    { $count ->
        [one] { $count } dia antes
       *[other] { $count } dias antes
    }

# Event type form: preset banners and meeting-pattern help (templates/event_type_form.html)
# Literal braces are escaped as {"{"} because Fluent reads a bare { as a placeable.

etf-preset-public = Está a criar um tipo de evento <strong>público</strong> &mdash; qualquer pessoa com o link pode agendar.
etf-preset-private = Está a criar um tipo de evento <strong>privado</strong> &mdash; só quem convidar pode agendar.
etf-preset-internal = Está a criar um tipo de evento <strong>interno</strong> &mdash; qualquer colega pode partilhar o link de agendamento.
etf-preset-team = Está a criar um tipo de evento <strong>de equipa</strong> &mdash; os agendamentos são distribuídos entre os membros da equipa.
etf-pattern-hint = Padrão próprio opcional. Marcadores: <code>{"{"}username{"}"}</code>, <code>{"{"}event{"}"}</code>, <code>{"{"}date{"}"}</code>, <code>{"{"}random{"}"}</code>. Deixe em branco para usar a predefinição da organização, definida pela administração.
etf-pattern-random-warning = Este padrão não tem o marcador <code>{"{"}random{"}"}</code>. Dois agendamentos deste tipo de evento no mesmo dia vão partilhar a mesma sala, e o segundo convidado pode entrar na reunião do primeiro. Use salas fixas só se for exatamente isso que pretende.
etf-webhook-hint = O URL de reunião de cada agendamento vem do webhook que a administração configurou em Administração &rarr; Webhook de reunião. Aqui não é preciso nenhum URL.

# Admin panel (templates/admin.html)

admin-page-title = Administração
admin-action-refused = Ação recusada:
admin-error-last-admin = Este é o último administrador ativo. Promova ou ative outro administrador primeiro.
admin-logo = Logotipo da empresa
admin-logo-help = Aparece nas páginas públicas de marcação. PNG, JPEG, GIF ou WebP, no máximo 2 MB.
admin-logo-light = Tema claro
admin-logo-dark = Tema escuro
admin-logo-dark-help = Opcional. Aparece quando o visitante usa o tema escuro; sem ele, o logótipo claro é usado nos dois temas.
admin-logo-refused = O logótipo não foi guardado. Carregue uma imagem PNG, JPEG, GIF ou WebP com 2 MB no máximo.
admin-favicon = Favicon
admin-favicon-help = Aparece nos separadores do navegador e nos marcadores. Recomendado: um PNG quadrado com pelo menos 32×32 píxeis, no máximo 512 KB. Sem favicon, aparece o ícone do Agendas.pt.
admin-favicon-refused = O favicon não foi guardado. Carregue uma imagem PNG, JPEG, GIF ou WebP com 512 KB no máximo.
admin-upload-save-failed = Não foi possível escrever o ficheiro no diretório de dados do servidor. O registo do servidor tem os detalhes.
admin-favicon-saved = Favicon guardado.

# User and team avatar uploads (#307)
avatar-upload-refused = A imagem não foi guardada. Carregue uma imagem PNG, JPEG, GIF ou WebP com 2 MB no máximo.
avatar-upload-save-failed = Não foi possível guardar a imagem no servidor. Tente novamente mais tarde, ou peça ao seu administrador que verifique o registo do servidor.
admin-company-link = Link da empresa
admin-company-link-help = Nas páginas de agendamento públicas, o logotipo aponta para esto URL. Deixe em branco para não criar link.
admin-theme = Tema
admin-theme-help = Escolha um tema de cores para todas as páginas. A alternância entre claro e escuro é independente: os temas adaptam-se aos dois modos.
admin-theme-default = Predefinido
admin-theme-default-desc = Azul limpo
admin-theme-nord-desc = Geada ártica
admin-theme-dracula-desc = Roxo escuro
admin-theme-gruvbox-desc = Retrô quente
admin-theme-solarized-desc = O clássico do Ethan
admin-theme-tokyo-desc = Cidade em neon
admin-theme-custom = Personalizado
admin-theme-custom-desc = Suas cores
admin-custom-colors = Cores personalizadas
admin-color-accent = Cor de destaque
admin-color-accent-hover = Destaque ao passar o cursor
admin-color-bg = Fundo
admin-color-surface = Superfície
admin-color-text = Texto
admin-save-theme = Guardar o tema
admin-users = Utilizadores
admin-user-filter = Filtrar por nome ou e-mail…
admin-badge-admin = administrador
admin-badge-disabled = desativado
admin-impersonate = Personificar
admin-demote = Despromover
admin-promote = Promover
admin-disable = Desativar
admin-enable = Ativar
admin-delete = Eliminar
admin-no-users-match = Nenhum utilizador corresponde ao filtro.
admin-no-users = Ainda não há utilizadores.
admin-groups = Grupos
admin-group-filter = Filtrar por nome do grupo…
admin-group-name = Nome do grupo
admin-weight = peso:
admin-no-groups-match = Nenhum grupo corresponde ao filtro.
admin-no-groups = Ainda não há grupos sincronizados. Os grupos são sincronizados automaticamente a partir do seu fornecedor OIDC.
admin-auth-settings = Definições de acesso
admin-registration-enabled = Registo ativado
admin-allowed-domains = Domínios de e-mail permitidos
admin-allowed-domains-hint = (separados por vírgulas, em branco para permitir todos)
admin-save-auth = Guardar as definições de acesso
admin-system-settings = Definições do sistema
admin-base-url = URL base
admin-base-url-help = URL público desta instância. Usado nos redirecionamentos OIDC e nos links dos e-mails (aprovar/recusar, cancelar, lembretes).
admin-private-hosts = Lista de hosts privados permitidos
admin-private-hosts-help = Nomes de host, separados por vírgulas, que podem resolver para IPs privados ou reservados nas fontes CalDAV/EWS (exceção à proteção contra SSRF). Adicione apenas hosts que controla (por exemplo, um servidor de agenda na mesma rede Docker). Deixe em branco para manter a proteção ativa em todos os hosts.
admin-trusted-proxies = Proxies de confiança
admin-trusted-proxies-help = Endereços ou intervalos CIDR dos proxies inversos cujo cabeçalho X-Forwarded-For é aceite para distinguir os clientes nos limites de pedidos. Deixe em branco para o valor predefinido (intervalos de loopback, privados, locais únicos e link-local: um proxy no mesmo servidor ou na mesma rede Docker). Escreva none quando o Agendas.pt é acedido diretamente, para que um cliente não possa fazer-se passar por outro endereço.
admin-trusted-proxies-everyone = Proxies de confiança: «{ $entry }» confiaria em todos os endereços, e qualquer cliente poderia fazer-se passar por outro. Indique antes o endereço ou o intervalo do seu proxy.
admin-trusted-proxies-invalid = Proxies de confiança: «{ $entry }» não é um endereço IP nem um intervalo CIDR.
admin-german-formal = Tratamento em alemão
admin-german-formal-du = Informal (du)
admin-german-formal-sie = Formal (Sie)
admin-german-formal-help = Como as páginas e os e-mails se dirigem aos visitantes cujo navegador pede alemão. Os utilizadores que escolheram um idioma em Perfil e definições mantêm o seu.
admin-unset-env = Remova a variável de ambiente para poder editar isto aqui.
admin-save-system = Guardar as definições do sistema
admin-status = Estado:
admin-status-enabled = ativado
admin-status-disabled = desativado
admin-status-disabled-paren = (desativado)
admin-status-configured = configurado
admin-status-not-configured = não configurado
admin-via-environment = (pelo ambiente)
admin-issuer = Emissor:
admin-client-id = ID do cliente:
admin-instance = Instância:
admin-oidc-settings = Definições de OIDC
admin-oidc-enabled = OIDC ativado
admin-issuer-url = URL do emissor
admin-client-id-label = ID do cliente
admin-client-secret = Segredo do cliente
admin-keep-current-hint = (deixe em branco para manter o atual)
admin-keep-current-set-hint = (deixe em branco para manter o atual; já está definido)
admin-keep-unchanged = Deixe em branco para não alterar
admin-oidc-auto-register = Registar automaticamente os novos utilizadores vindos do OIDC
admin-save-oidc = Guardar as definições de OIDC
admin-google = Google Calendar (OAuth2)
admin-save-google = Guardar as definições OAuth2 do Google
admin-captcha = Captcha
admin-instance-url = URL da instância
admin-site-key = Chave do site
admin-secret = Segredo
admin-widget-url = URL do script do widget
admin-widget-url-help = Altere se o CDN estiver bloqueado. As mudanças valem logo após guardar.
admin-wasm-url = URL do WASM do widget
admin-wasm-url-help = De onde o widget carrega o seu motor de resolução. Indique o ficheiro WASM servido pelo seu servidor Cap para que as páginas de marcação deixem de contactar cdn.jsdelivr.net. Deixe em branco para o valor predefinido.
admin-captcha-wasm-url-invalid = O URL do WASM do widget tem de ser um URL http(s) absoluto.
admin-captcha-disable-help = Deixe em branco o URL da instância, a chave do site e o segredo para desativar o captcha nas páginas de agendamento.
admin-save-captcha = Guardar as definições do captcha
admin-resources = Recursos
admin-resources-help = Recursos partilhados agendáveis (laboratório de demonstração, salas de reunião) baseados num feed de agenda. Vinculados a tipos de evento, um recurso ocupado bloqueia os agendamentos.
admin-resource-stats = Eventos em cache: { $events } &middot; Vinculado a { $attached } tipo(s) de evento
admin-never = nunca
admin-resource-sync-failed = (a última tentativa falhou: { $error })
admin-writeback-enabled = Escrita: ativada ({ $via })
admin-writeback-readonly = Escrita: apenas leitura
admin-teams-allowed = Equipas permitidas:
admin-teams-allowed-none = nenhuma (apenas administradores globais)
admin-sync-now = Sincronizar agora
admin-test-write = Testar a escrita
admin-delete-resource-confirm = Eliminar este recurso? Os tipos de evento que o usam deixarão de o verificar.
admin-name = Nome
admin-name-help = Deixe em branco para usar o nome do feed.
admin-feed-url = URL do feed ICS (endereço de publicação)
admin-feed-url-help = BlueMind: o endereço de agenda público ou privado da agenda do recurso.
admin-caldav-url = URL da coleção CalDAV (para escrita)
admin-caldav-url-help = Opcional. No BlueMind é deduzida automaticamente do URL do feed.
admin-caldav-username = Utilizador do CalDAV
admin-caldav-password = Palavra-passe do CalDAV
admin-resource-teams = Equipas autorizadas a usar este recurso
admin-resource-teams-help = Os administradores dessas equipas podem vincular o recurso aos tipos de evento da equipa. Em branco: apenas administradores globais.
admin-no-teams = Ainda não há equipas.
admin-save-resource = Guardar o recurso
admin-add-resource = Adicionar um recurso
admin-jitsi = Jitsi (links de reunião gerados automaticamente)
admin-jitsi-help = Quando o local de um tipo de evento é «Jitsi (sala gerada automaticamente)», o Agendas.pt cria um URL de sala novo para cada marcação: acrescenta o padrão abaixo ao seu URL base do Jitsi. Não é necessária nenhuma chamada a uma API externa.
admin-display-name = Nome de apresentação
admin-jitsi-display-name-placeholder = ex.: Meet DYB
admin-jitsi-display-name-help = Aparece para os convidados no seletor de horários e no formulário de agendamento. Se ficar em branco, usa-se «Videochamada».
admin-room-pattern = Padrão do nome da sala
admin-jitsi-disable-help = Deixe o URL base em branco para desativar a geração automática do Jitsi.
admin-save-jitsi = Guardar as definições do Jitsi
admin-meeting-webhook = Webhook de reunião (fornecedor próprio)
admin-webhook-url = URL do webhook
admin-webhook-display-name-placeholder = ex.: Zoom, Whereby, Custom Meet
admin-webhook-display-name-help = Aparece para os convidados no lugar do rótulo genérico «Videochamada».
admin-authentication = Autenticação
admin-auth-none = Nenhuma
admin-auth-hmac = HMAC-SHA256 (cabeçalho X-Calrs-Signature)
admin-shared-secret = Segredo partilhado
admin-webhook-disable-help = Deixe o URL em branco para desativar o webhook de reunião.
admin-save-webhook = Guardar as definições do webhook
admin-smtp = Definições de SMTP
admin-smtp-test-sent = E-mail de teste enviado.
admin-smtp-test-failed = Não foi possível enviar o e-mail de teste. Verifique os logs do servidor e suas definições de SMTP.
admin-smtp-env-error = Erro na definição de SMTP vinda do ambiente:
admin-smtp-host = Host:
admin-smtp-from = Remetente:
admin-smtp-enabled = SMTP ativado
admin-host = Host
admin-port = Porta
admin-tls-mode = Modo TLS
admin-tls-starttls = STARTTLS (porta 587)
admin-tls-implicit = TLS implícito (porta 465)
admin-tls-none = Nenhum, sem encriptação (apenas MTA local)
admin-smtp-username-hint = (deixe em branco para um relay sem autenticação)
admin-from-email = E-mail do remetente
admin-from-name = Nome do remetente
admin-save-smtp = Guardar as definições de SMTP
admin-send-test-email = Enviar um e-mail de teste para
admin-send-test-email-hint = (por predefinição, o e-mail da sua conta)
admin-send-test-email-btn = Enviar o e-mail de teste
admin-smtp-clear-confirm = Eliminar a definição de SMTP guardada no base de dados?
admin-clear-db-config = Limpar a definição do base de dados
admin-sms = Definições de SMS
admin-sms-help = Os convidados podem receber SMS quando o tipo de evento os tem ativados e deixam um número de telefone. Os anfitriões podem escolher os seus próprios alertas depois de verificarem um número de telemóvel.
admin-sms-test-sent = Mensagem de teste enviada.
admin-sms-test-checked = Credenciais aceitas.
admin-sms-test-error = O gateway de SMS recusou o pedido.
admin-sms-captcha-warning = O formulário de agendamento é público e o número do destinatário vem do convidado, então SMS sem captcha é um relay aberto que outra pessoa pode usar à sua custa. Configure o captcha acima e restrinja os países de destino nas definições do seu gateway.
admin-sms-sent-today = Enviados hoje:
admin-sms-segments-today = Segmentos cobrados hoje:
admin-sms-unknown-today = Sem resposta do gateway, contados no limite:
admin-sms-of-cap = de { $cap }
admin-sms-config-error = Erro na definição de SMS:
admin-sms-gateway = Gateway:
admin-sms-account = Conta:
admin-sms-sender = Remetente:
admin-sms-enabled = SMS ativados
admin-sms-gateway-label = Gateway
admin-required-on-switch = Obrigatório ao mudar de gateway
admin-sms-docs = Documentação da API do { $provider }
admin-sms-country = Código de país predefinido
admin-sms-country-hint = (usado quando os convidados indicam um número local)
admin-sms-daily-cap = Limite diário
admin-sms-daily-cap-hint = (segmentos de SMS cobrados por dia UTC para toda a instância, 0 para não limitar)
admin-sms-daily-cap-help = Uma mensagem com até 160 caracteres é um segmento, ou até 70 se tiver um carácter fora do alfabeto GSM; uma mensagem mais longa é cobrada como um segmento por cada 153 caracteres (67), e as mensagens de teste também contam. Ultrapassado o limite, o Agendas.pt deixa de enviar SMS e continua a enviar e-mails, para que nenhuma marcação falhe por se ter esgotado o orçamento de SMS.
admin-save-sms = Guardar as definições de SMS
admin-send-test-sms = Enviar uma mensagem de teste para
admin-send-test-sms-hint-check = (deixe em branco para apenas verificar as credenciais)
admin-send-test-sms-hint-e164 = (formato E.164)
admin-test-gateway = Testar o gateway
admin-sms-clear-confirm = Eliminar a definição de SMS guardada no base de dados?
admin-sms-allow-all = Permitir que qualquer utilizador ative os SMS para os convidados e para si próprio
admin-sms-allow-all-help = Por predefinição, só os administradores podem ativar os SMS. Todas as mensagens gastam crédito da conta configurada aqui.
admin-save-policy = Guardar a política
admin-guest-footer = Rodapé dos e-mails para convidados
admin-guest-footer-help = Um texto curto acrescentado no fim de cada e-mail enviado aos convidados e participantes: confirmações, lembretes, cancelamentos, etc. Os e-mails para o anfitrião, e para o membro da equipa que reivindicou a marcação, não mudam.
admin-guest-footer-default = Rodapé predefinido
admin-guest-footer-default-help = Usado quando um tipo de evento não tem rodapé próprio. O mesmo texto é enviado em todos os idiomas. Apenas negrito, itálico e links.
admin-guest-footer-allow-all = Permitir que todos os utilizadores definam um rodapé nos seus tipos de evento
admin-guest-footer-allow-all-help = Desativado por predefinição: o rodapé é enviado em nome desta instância, por isso só os administradores o podem escrever. Um rodapé definido num tipo de evento substitui o predefinido acima.
admin-save-guest-footer = Guardar o rodapé

# Admin panel: overview, section tabs, users table (templates/admin.html)

admin-copy = Copiar
admin-copied = Copiado
admin-sections = Secções da administração
admin-tab-overview = Visão geral
admin-tab-users = Utilizadores
admin-tab-access = Início de sessão e segurança
admin-tab-notifications = E-mail e SMS
admin-tab-meetings = Links de reunião
admin-tab-resources = Recursos
admin-tab-branding = Identidade visual
admin-tab-system = Sistema
admin-att-title = Requer atenção
admin-mast-users = { $count ->
    [one] { $count } utilizador
   *[other] { $count } utilizadores
}
admin-mast-bookings = { $count ->
    [one] { $count } marcação
   *[other] { $count } marcações
}
admin-mast-attention = { $count ->
    [one] { $count } item requer atenção.
   *[other] { $count } itens requerem atenção.
}
admin-mast-clear = Nada requer atenção.
admin-sev-failing = Com falhas
admin-sev-missing = Em falta
admin-sev-off = Desligado
admin-sev-exposed = Exposto
admin-sev-expiring = A expirar
admin-sev-stale = Desatualizado
admin-fig-title = Números principais
admin-chart-week-short = S{ $week }
admin-chart-now = agora
admin-chart-ended-key = Canceladas, recusadas ou expiradas, contadas por baixo de cada semana
admin-pct = { $value }%
admin-att-review = Rever
admin-att-smtp-error = A configuração SMTP do ambiente é inválida: não é enviado nenhum e-mail.
admin-att-smtp-missing = O e-mail não está configurado: convidados e anfitriões não recebem confirmações, lembretes nem cancelamentos por e-mail.
admin-att-smtp-disabled = O envio de e-mails está desligado.
admin-att-sources-failing = Fontes de agenda com falhas na sincronização
admin-att-writeback = Marcações futuras em falta na agenda do anfitrião
admin-att-sms-captcha = O SMS está configurado sem captcha: o formulário público de marcação pode ser usado para enviar mensagens pagas.
admin-att-resources-failing = Feeds de recursos com falhas na sincronização
admin-att-pending-expiring = Pedidos pendentes que expiram nas próximas 24 horas
admin-att-sources-stale = Fontes de agenda sem sincronização há mais de 24 horas
admin-att-base-url = O URL base público não está definido: os links nos e-mails e os redirecionamentos do início de sessão único podem não funcionar.
admin-kpi-bookings = Marcações, últimos 30 dias
admin-kpi-prev = 30 dias anteriores: { $count }
admin-kpi-upcoming = Próximas reuniões
admin-kpi-upcoming-week = Próximos 7 dias: { $count }
admin-kpi-pending = Pedidos pendentes
admin-kpi-pending-expiring = Expiram nas próximas 24 horas: { $count }
admin-kpi-pending-none = Nada à espera de aprovação
admin-kpi-pending-ok = Nenhum expira nas próximas 24 horas
admin-kpi-active = Utilizadores ativos
admin-kpi-active-sub = Iniciaram sessão nos últimos 30 dias, do total de contas ativas
admin-chart-weekly = Marcações por semana
admin-chart-weekly-help = Marcações feitas em cada semana nas últimas 12 semanas, por estado atual.
admin-series-confirmed = Confirmadas
admin-series-pending = Pendentes
admin-series-ended = Canceladas ou recusadas
admin-chart-bar-label = Semana de { $week }: { $confirmed } confirmadas, { $pending } pendentes, { $ended } canceladas ou recusadas
admin-chart-table = Mostrar como tabela
admin-chart-week = Semana de
admin-chart-total = Total
admin-chart-empty = Nenhuma marcação nas últimas 12 semanas.
admin-status-title = Marcações por estado
admin-status-empty = Ainda não há marcações.
admin-st-cancelled = Canceladas
admin-st-declined = Recusadas
admin-st-expired = Expirada — Sem resposta
admin-svc-title = Serviços
admin-svc-email = E-mail (SMTP)
admin-svc-sms = SMS
admin-svc-oidc = Início de sessão único (OIDC)
admin-svc-google = Google Calendar
admin-svc-microsoft = Microsoft 365 / Outlook.com
admin-svc-registration = Registo aberto
admin-svc-jitsi = Links de reunião Jitsi
admin-svc-webhook = Webhook de reunião
admin-svc-base-url = URL base público
admin-state-error = erro
admin-top-event-types = Tipos de evento mais marcados
admin-top-hosts = Anfitriões mais solicitados
admin-top-help = Marcações confirmadas feitas nos últimos 90 dias.
admin-top-empty = Nenhuma marcação confirmada nos últimos 90 dias.
admin-top-team = equipa
admin-health-title = Estado das agendas
admin-health-help = Estado de sincronização de cada fonte de agenda, e marcações que não foi possível escrever na agenda de um anfitrião.
admin-health-healthy = Em bom estado
admin-health-failing = Com falhas
admin-health-stale = Sem sincronizar há 24 h
admin-health-disabled = Desligadas
admin-health-writeback-count = Falhas de escrita
admin-health-no-sources = Ainda não há nenhuma fonte de agenda ligada.
admin-health-failing-title = Fontes com falhas na sincronização
admin-health-col-source = Fonte
admin-health-col-owner = Proprietário
admin-health-col-error = Último erro
admin-health-col-since = Com falhas desde
admin-health-attempts = Tentativas falhadas: { $count }
admin-health-owner-hint = A disponibilidade continua a ser calculada a partir da última sincronização bem-sucedida. O proprietário vê o erro na sua página Fontes de agenda e recebe um e-mail se o erro persistir.
admin-health-writeback-title = Marcações em falta na agenda do anfitrião
admin-health-col-booking = Marcação
admin-health-col-host = Anfitrião
admin-health-col-retry = Nova tentativa
admin-health-retrying = a tentar novamente
admin-health-retry-exhausted = tentativas esgotadas
admin-health-resources-title = Feeds de recursos com falhas na sincronização
admin-inv-title = Inventário
admin-inv-users = Contas de utilizador
admin-inv-users-sub = Administradores: { $admins }, desativadas: { $disabled }
admin-inv-signin-sub = Palavra-passe: { $local }, SSO: { $sso }
admin-inv-new-users = Contas novas, 30 dias
admin-inv-mfa-sub = Contas locais com dois fatores ativados
admin-inv-teams = Equipas
admin-inv-groups-sub = Grupos OIDC: { $count }
admin-inv-event-types = Tipos de evento
admin-inv-event-types-sub = Ativos: { $enabled }, de equipa: { $team }
admin-inv-bookings = Marcações
admin-inv-bookings-sub = Confirmadas: { $count }
admin-inv-sources = Fontes de agenda
admin-inv-sources-sub = Ativas: { $count }
admin-inv-resources-failing = Feeds com falhas: { $count }
admin-inv-sms = SMS, últimos 30 dias
admin-inv-sms-today = hoje: { $count }
admin-users-filter-label = Filtrar utilizadores
admin-filter-all = Todos
admin-filter-admins = Administradores
admin-filter-disabled = Desativados
admin-filter-never = Nunca iniciaram sessão
admin-provider-local = Palavra-passe
admin-provider-oidc = SSO
admin-col-user = Utilizador
admin-col-role = Função
admin-col-signin = Início de sessão
admin-col-last = Último início de sessão
admin-col-created = Registado em
admin-col-actions = Ações
admin-user-actions = Ações para { $name }
admin-role-user = membro
admin-badge-mfa = 2FA
admin-delete-confirm-btn = Eliminar definitivamente
admin-users-shown = %1 de %2 utilizadores

# Admin panel: strings carrying markup or literal braces (templates/admin.html)

admin-delete-user-confirm = Eliminar permanentemente o utilizador { $email }?{"\u000A"}{"\u000A"}Isso remove a conta dele, o perfil de agendamento, as fontes de agenda, os tipos de evento e todos os dados que pertencem exclusivamente a ele. Agendamentos passados serão eliminados junto com os tipos de evento.{"\u000A"}{"\u000A"}Para utilizadores de OIDC/SSO: se o registo automático estiver ativado, esta pessoa será recriada no próximo início de sessão.{"\u000A"}{"\u000A"}Esta ação não pode ser desfeita.
admin-system-settings-help = URL pública e definições de segurança de rede. Também podem ser definidas pelas variáveis de ambiente <code>CALRS_BASE_URL</code> e <code>CALRS_ALLOW_PRIVATE_HOSTS</code>. Quando uma variável de ambiente está definida, ela <strong>tem prioridade</strong> sobre o valor abaixo.
admin-set-by-env = definido pelo ambiente ({ $var }), com prioridade sobre o valor guardado
admin-google-help = Para ativar a integração com o Google Calendar, crie credenciais OAuth2 na <a href="https://console.cloud.google.com/apis/credentials" target="_blank" style="color: var(--accent);">Google Cloud Console</a>. Ative a <strong>CalDAV API</strong> (leitura dos períodos ocupados e escrita das marcações) e a <strong>Google Calendar API</strong> (links do Google Meet) e, depois, adicione { $redirect_uri } como URI de redirecionamento autorizado.
admin-room-pattern-help = Marcadores disponíveis: <code>{"{"}username{"}"}</code> (organizador), <code>{"{"}event{"}"}</code> (identificador do tipo de evento), <code>{"{"}date{"}"}</code> (AAAAMMDD), <code>{"{"}random{"}"}</code> (8 caracteres). Predefinição: { $default }.
admin-room-pattern-warning = Sem <code>{"{"}random{"}"}</code> o nome da sala é previsível: dois convidados que agendem o mesmo tipo de evento no mesmo dia acabam na mesma sala e podem ver a reunião um do outro. Salas fixas são permitidas (por exemplo, uma sala pessoal por organizador), mas ative isso só se entender a contrapartida.
admin-meeting-webhook-help = Quando o local de um tipo de evento é «Webhook (fornecedor próprio)», o Agendas.pt envia os dados do agendamento por POST para esto URL na confirmação e espera de volta um corpo JSON <code>{"{"}"url": "https://..."{"}"}</code>.
admin-auth-hmac-help = Com HMAC, o Agendas.pt envia <code>X-Calrs-Signature: sha256=&lt;hex&gt;</code> calculado sobre o corpo bruto do pedido.
admin-tls-none-warning = Escolha <strong>Nenhum</strong> apenas para um relay nesta máquina que não ofereça STARTTLS, ou cujo certificado seja autoassinado. As mensagens, e quaisquer credenciais, trafegam sem encriptação.
admin-smtp-env-error-help = Corrija as variáveis de ambiente <code>CALRS_SMTP_*</code>, ou remova-as para gerir o SMTP pelo base de dados aqui.
admin-smtp-env-managed = Gerido por <strong>variáveis de ambiente</strong> (têm prioridade sobre o base de dados). Altere as variáveis <code>CALRS_SMTP_*</code>, ou remova-as para gerir o SMTP daqui.
admin-smtp-env-help = Como alternativa, configure por variáveis de ambiente (que têm prioridade sobre isto): <code>CALRS_SMTP_HOST</code>, <code>CALRS_SMTP_PORT</code>, <code>CALRS_SMTP_TLS_MODE</code> (<code>starttls</code>, <code>tls</code> ou <code>none</code>), <code>CALRS_SMTP_USERNAME</code>, <code>CALRS_SMTP_PASSWORD</code>, <code>CALRS_SMTP_FROM_EMAIL</code>, <code>CALRS_SMTP_FROM_NAME</code>. Só <code>CALRS_SMTP_HOST</code> e <code>CALRS_SMTP_FROM_EMAIL</code> são obrigatórias; omita utilizador e palavra-passe para retransmitir por um MTA local sem autenticação.
admin-sms-env-error-help = Corrija as variáveis de ambiente <code>CALRS_SMS_*</code>, ou remova-as para gerir os SMS pelo base de dados aqui.
admin-sms-env-managed = Gerido por <strong>variáveis de ambiente</strong> (têm prioridade sobre o base de dados). Altere as variáveis <code>CALRS_SMS_*</code>, ou remova-as para gerir os SMS daqui.
admin-sms-env-help = Como alternativa, configure por variáveis de ambiente (que têm prioridade sobre isto): <code>CALRS_SMS_PROVIDER</code>, <code>CALRS_SMS_API_KEY</code>, <code>CALRS_SMS_API_SECRET</code>, <code>CALRS_SMS_SENDER</code>, <code>CALRS_SMS_BASE_URL</code>, <code>CALRS_SMS_DAILY_CAP</code>, <code>CALRS_SMS_DEFAULT_COUNTRY_CODE</code>.
admin-sms-trial-warning = <strong>O modo de teste da Twilio está ativado</strong> (<code>CALRS_SMS_TWILIO_TRIAL</code>). Os convidados recebem o modelo predefinido da Twilio <code>sms_appointment_reminders</code> em vez da mensagem real, e apenas números verificados na sua consola da Twilio são contactados. É um recurso de teste para contas de avaliação. Remova a variável antes de aceitar agendamentos.

# Calendar source form: backend picker (templates/source_form.html)

source-form-backend-help = Escolha o protocolo que o seu servidor fala. O EWS é voltado a instalações locais do Exchange 2019/2016/2013.

admin-sms-going-live = <strong>Antes de entrar em produção:</strong> restrinja os países de destino no seu gateway (na Twilio isso se chama Geo Permissions), mantenha a conta pré-paga sem carregamentos automáticos, e deixe o captcha ativado. Juntas, essas três medidas limitam quanto uma tentativa de SMS pumping lhe pode custar.

troubleshoot-heading = Diagnóstico de disponibilidade

# Host-side form validation errors (src/web/mod.rs)

form-error-team-name-slug-required = O nome e o identificador são obrigatórios.
form-error-team-name-length = O nome não pode passar de 255 caracteres.
form-error-team-description-length = A descrição não pode passar de 5000 caracteres.
form-error-slug-charset = O identificador só pode conter letras minúsculas, números e hifens.
form-error-slug-reserved = Este identificador é reservado. Por favor, escolha outro.
form-error-team-slug-taken = Já existe uma equipa com este identificador.
form-error-title-required = É preciso um título para gerar o identificador.
form-error-event-type-slug-taken = Já existe um tipo de evento com este identificador.
form-error-event-type-slug-taken-team = Já existe um tipo de evento com este identificador nesta equipa.
form-error-event-type-title-required = O título é obrigatório.
form-error-event-type-title-length = O título pode ter, no máximo, 255 caracteres.
form-error-event-type-duration = A duração tem de ser um número inteiro de minutos, de 1 a 1440 (24 horas).
form-error-event-type-number = Os intervalos, o aviso mínimo, o lembrete e os convidados adicionais têm de ser números inteiros, iguais ou superiores a 0.
form-error-event-type-horizon = O horizonte de marcação tem de ser um número inteiro de dias, igual ou superior a 0. Deixe em branco para não ter limite.
form-error-location-required = Os detalhes do local são obrigatórios (por exemplo, um link de videochamada, um telefone ou um endereço).
form-error-bookable-range-order = A data de fim tem de ser igual ou posterior à data de início.
form-error-bookable-range-invalid = Introduza as datas no formato AAAA-MM-DD.
form-error-not-team-admin = Não é administrador desta equipa.
form-error-no-account = Nenhum perfil de agendamento encontrado. Por favor, fale com a administração.
form-error-all-fields-required = Todos os campos são obrigatórios.
form-error-encryption = Erro de encriptação.
form-error-connection-failed = A ligação falhou: { $error }. Verifique o URL e as credenciais, ou marque «Ignorar o teste de ligação» para guardar mesmo assim.

# Settings page flash (src/web/mod.rs)

settings-saved = Definições guardadas.

# Profile settings validation and flash messages (src/web/mod.rs)

settings-error-name-length = O nome deve ter entre 1 e 255 caracteres.
settings-error-username-length = O nome de utilizador deve ter pelo menos 2 caracteres.
settings-error-username-taken = Este nome de utilizador já está em uso.
settings-error-booking-email = Indique, por favor, um endereço de e-mail de agendamento válido.
settings-error-save-failed = Não foi possível guardar as definições.

# Host-facing error responses (src/web/mod.rs)

error-team-not-found-or-not-admin = Equipa não encontrada, ou não é administrador dela.
error-team-not-found = Equipa não encontrada.
error-event-type-not-found = Tipo de evento não encontrado.
error-decrypt-failed = Não foi possível desencriptar as credenciais guardadas.
error-source-not-found = Fonte não encontrada.
error-source-no-password = Esta fonte não tem palavra-passe guardada.
error-oauth-invalid-state = Parâmetro de estado inválido. Por favor, tente novamente.
error-oauth-no-code = Nenhum código de autorização recebido.
error-oauth-not-configured = O Google OAuth2 não está configurado.
error-no-scheduling-account = Nenhum perfil de agendamento encontrado.
error-private-event-type-not-found = Tipo de evento privado não encontrado.
error-access-denied = Acesso negado.

# Guest booking-flow errors (src/web/mod.rs)

error-slot-unavailable = Este horário já não está disponível.
error-slot-too-soon = Este horário já não está disponível (muito em cima da hora).
error-slot-beyond-horizon = Este horário está além da janela de agendamento.
error-slot-not-yet-bookable = Este horário ainda não está aberto a marcações.
error-invite-required = Este tipo de evento exige um link de convite.
error-invite-invalid = Link de convite inválido.
error-invite-expired = Este link de convite expirou.
error-invite-used = Este link de convite já foi usado.
error-invalid-date = Data inválida.
error-invalid-time = Horário inválido.
error-invalid-date-format = Formato de data inválido.
error-invalid-time-format = Formato de horário inválido.
error-too-many-bookings = Demasiadas tentativas de agendamento. Por favor, tente novamente em alguns minutos.
error-too-many-requests = Demasiados pedidos. Por favor, tente novamente mais tarde.
error-no-members-available = Nenhum membro da equipa está disponível para este horário.
error-dynamic-group-public-only = Links de grupo dinâmicos só estão disponíveis para tipos de evento públicos.
error-user-not-found = Utilizador não encontrado.

# Booking action error page: titles (templates/booking_action_error.html)

bae-title-captcha = Falha na verificação do captcha
bae-title-invalid-booking = Dados do agendamento inválidos
bae-title-unavailable = Indisponível de momento
bae-title-cannot-approve = Não é possível aprovar este agendamento
bae-title-invalid-link = Link inválido
bae-title-invalid-or-expired = Link inválido ou expirado
bae-title-booking-not-found = Agendamento não encontrado
bae-title-already-approved = Já aprovado
bae-title-already-declined = Já recusado
bae-title-already-cancelled = Já cancelado
bae-title-booking-cancelled = Agendamento cancelado
bae-title-booking-declined = Agendamento recusado

# Booking action error page: bodies

bae-body-go-back = Por favor, volte e tente novamente.
bae-body-unavailable = O organizador já não está a aceitar agendamentos para esta data. Por favor, escolha outra data ou volte mais tarde.
bae-body-resource-gone = Um recurso necessário já não está disponível neste horário. Peça ao convidado para escolher outro horário.
bae-body-no-claim-token = Nenhum token indicado.
bae-body-claim-invalid = Este link já não é válido.
bae-body-booking-gone = Este agendamento já não existe.
bae-body-decline-link-invalid = Este link de recusa é inválido, expirou, ou o agendamento já foi processado.
bae-body-cancel-link-invalid = Este link de cancelamento é inválido, expirou, ou o agendamento já foi cancelado.
bae-body-cancel-link-invalid-short = Este link de cancelamento é inválido ou expirou.
bae-body-reschedule-link-invalid = Este link de remarcação é inválido, expirou, ou o agendamento já foi processado.
bae-body-approval-link-invalid = Este link de aprovação é inválido ou expirou.
bae-body-already-approved = Este agendamento já foi aprovado.
bae-body-already-declined = Este agendamento já foi recusado.
bae-body-already-cancelled = Este agendamento já foi cancelado.
bae-body-was-cancelled = Este agendamento foi cancelado.
bae-body-declined-by-host = Este agendamento foi recusado pelo organizador.

# Booking form validation (src/web/mod.rs)

validate-name-length = O nome deve ter entre 1 e 255 caracteres.
validate-email-length = O e-mail deve ter entre 1 e 255 caracteres.
validate-email-invalid = Indique, por favor, um endereço de e-mail válido.
validate-notes-length = As observações não podem passar de 5000 caracteres.
validate-date-too-far = Não é possível agendar com mais de um ano de antecedência.
validate-guest-footer-too-long = O rodapé do e-mail não pode ter mais de 500 caracteres.

# Additional guests and dynamic group links (src/web/mod.rs)

guests-not-allowed = Este tipo de evento não aceita convidados adicionais.
guests-too-many =
    { $max ->
        [one] Pode adicionar no máximo um convidado adicional.
       *[other] Pode adicionar no máximo { $max } convidados adicionais.
    }
guests-invalid-email = E-mail de convidado adicional inválido: { $email }
dynamic-group-min-usernames = Os links de grupo dinâmico exigem pelo menos dois nomes de utilizador.
dynamic-group-user-not-found = Utilizador “{ $username }” não encontrado.
dynamic-group-user-opted-out = O utilizador “{ $username }” não ativou os links de grupo dinâmico.

error-slot-unavailable-member = Este horário já não está disponível ({ $username } tem um conflito).

# Pending requests: slot hold, expiry and approval re-check (#234)

sms-expired = Pedido expirado: { $event }, { $date } às { $time } ({ $tz }). Sem resposta do anfitrião; marque outra hora.
email-pending-expired-status = Pedido expirado
email-pending-expired-headline = O seu pedido de marcação expirou: o anfitrião não respondeu a tempo. Escolha outra hora.
email-pending-expired-action = Escolher outra hora
bae-body-host-busy = O anfitrião (ou um membro obrigatório da equipa) já não está livre a esta hora. Peça ao convidado que escolha outro horário.
bae-body-host-not-synced = A agenda Microsoft de um anfitrião ainda não terminou a primeira sincronização, por isso o Agendas.pt não consegue saber se esta hora está livre. Tente novamente daqui a um minuto, ou consulte o erro de sincronização da fonte em Fontes de agenda.
bookings-error-generic = Ocorreu um erro.
bookings-error-no-bookable-dates = Este tipo de evento já não tem datas disponíveis para marcação, por isso o convidado não poderia escolher uma nova hora. Alargue primeiro o período.
bookings-error-reschedule-pending = Já foi pedido ao convidado que escolhesse uma nova hora, e ainda não respondeu.
bookings-error-reschedule-resend-too-soon = O pedido foi enviado ao convidado há menos de uma hora. Tente novamente mais tarde.
bookings-resend-reschedule = Reenviar pedido
bookings-resend-reschedule-hint = Enviar novamente o mesmo link ao convidado (no máximo uma vez por hora)
troubleshoot-detail-pending-request = { $title } (pedido pendente)
troubleshoot-detail-claimed-booking = { $title } (marcação reivindicada)
troubleshoot-detail-unsupported-recurrence = { $calendar } (uma regra de repetição que o Agendas.pt não consegue ler, contada como ocupada a partir do início)
etf-pending-blocks-slot = Os pedidos pendentes bloqueiam o horário
etf-pending-blocks-slot-help = Enquanto um pedido espera pela sua resposta, mais ninguém pode marcar essa hora, neste tipo de evento ou em qualquer outro seu.
etf-pending-expiry = Expiração dos pedidos
etf-pending-expiry-help = Os pedidos sem resposta expiram quando a reunião começa. Pode definir um prazo mais curto, que pode ser encurtado se as marcações fecharem mais cedo. Em qualquer dos casos, pode receber até dois lembretes com pelo menos duas horas de intervalo. Quando um pedido expira, é pedido ao convidado que escolha outra hora.
etf-pending-expiry-never = Até ao início da reunião

etf-pending-expiry-hours =
    { $hours ->
        [one] Após { $hours } hora
       *[other] Após { $hours } horas
    }

# Host, watcher and remaining guest emails (src/email.rs, #209)

email-footer-sent-by = Enviado por
email-sender-via = { $host } via { $instance }
email-date-at-time = { $date } às { $time }
email-detail-phone = Telefone:
email-detail-expires = Expira:
email-detail-new-date = Nova data:
email-detail-new-time = Nova hora:
email-detail-previous = Anterior:
email-detail-requested = Pedida:
email-detail-originally = Inicialmente:
email-detail-organizer = Organizador:
email-detail-booked-by = Marcado por:
email-detail-invited-by = Convidado por:
email-detail-message = Mensagem:
email-action-approve = Aprovar
email-action-decline = Recusar
email-action-pick-new-time = Escolher uma nova hora
email-host-approve-line = Aprovar: { $url }
email-host-decline-line = Recusar: { $url }
email-host-approval-dashboard = Inicie sessão no seu painel para confirmar ou recusar esta marcação.
email-host-new-subject = Nova marcação: { $event }, { $guest } ({ $date })
email-host-new-heading = Nova marcação!
email-host-new-message = { $guest } marcou um horário consigo.
email-host-confirmed-subject = Confirmada: { $event }, { $guest } ({ $date })
email-host-confirmed-heading = Marcação confirmada
email-host-confirmed-message = Aprovou a marcação com { $guest }.
email-host-confirmed-footer = O evento foi adicionado à sua agenda.
email-host-sync-failure-subject = Ação necessária: agenda não atualizada para { $event } ({ $date })
email-host-sync-failure-heading = A sua agenda não foi atualizada
email-host-sync-failure-intro = Esta marcação mudou de hora, mas o Agendas.pt não conseguiu atualizar o evento no seu Google Calendar. O convidado tem a nova hora; a sua agenda ainda mostra a antiga.
email-host-sync-failure-action = Abra o evento no Google Calendar e mude-o para a hora acima. Mova o evento existente em vez de o criar de novo; caso contrário, o link do Google Meet que o convidado já tem deixa de funcionar.
email-writeback-failure-subject = Ação necessária: { $event } ({ $date }) não está na sua agenda
email-writeback-failure-heading = Falta uma marcação na sua agenda
email-writeback-failure-intro = O Agendas.pt não conseguiu adicionar esta marcação à sua agenda, mesmo após várias tentativas. A marcação está confirmada e o convidado tem o convite.
email-writeback-failure-action = Adicione o evento à sua agenda para não se esquecer dele, e verifique a fonte de agenda no Agendas.pt. O Agendas.pt continua a tentar durante mais algumas horas; não voltará a receber este e-mail para esta marcação.
email-detail-error = Erro:
email-source-failure-subject = Ação necessária: a fonte de agenda «{ $source }» não está a sincronizar
email-source-failure-heading = Uma fonte de agenda deixou de sincronizar
email-source-failure-intro = O Agendas.pt não consegue sincronizar esta fonte de agenda há mais de uma hora. As suas páginas de marcação continuam a oferecer horários, mas com base na última sincronização bem-sucedida, por isso os eventos adicionados ou mudados desde então não são tidos em conta.
email-source-failure-action = Verifique a fonte na página Fontes de agenda: a causa habitual é uma palavra-passe expirada ou um acesso revogado. Só voltará a ter notícias desta fonte se ela recuperar e voltar a falhar.
email-detail-source = Fonte de agenda:
email-detail-failing-since = Com falhas desde:
email-host-reminder-subject = Lembrete: { $event }, { $guest } ({ $date })
email-host-reminder-heading = Próxima marcação
email-host-reminder-message = Lembrete: tem em breve uma marcação com { $guest }.
email-host-cancel-subject = Cancelada: { $event }, { $guest } ({ $date })
email-host-cancel-message-by-host = Cancelou esta marcação.
email-host-cancel-message-by-guest = { $guest } cancelou a marcação.
email-host-approval-subject = Ação necessária: { $event }, { $guest } ({ $date })
email-host-approval-heading = Ação necessária
email-host-approval-message = { $guest } quer marcar um horário consigo.
email-host-approval-reminder-subject = Lembrete: { $guest } está à espera da sua resposta ({ $event }, { $date })
email-host-approval-reminder-heading = Lembrete: ação necessária
email-host-approval-reminder-message = { $guest } continua à espera da sua resposta. Se não responder, o pedido é recusado automaticamente a { $deadline }.
email-host-approval-footer = Também pode tratar disto a partir do seu painel.
email-host-expired-subject = Expirado: { $event } com { $guest } ({ $date })
email-host-expired-heading = Pedido de marcação expirado
email-host-expired-message = Ninguém respondeu ao pedido de { $guest } dentro do prazo, por isso foi recusado automaticamente e foi pedido ao convidado que escolhesse outra hora.
email-host-expired-footer = Pode alterar o tempo de espera dos pedidos nas definições do tipo de evento.
email-host-reschedule-request-subject = Pedido de reagendamento: { $event }, { $guest } ({ $email })
email-host-reschedule-request-message = { $guest } quer reagendar a marcação.
email-watcher-claim-subject = Disponível para reivindicar: { $event }, { $guest } ({ $date })
email-watcher-claim-message = Há uma nova marcação disponível para reivindicar. Clique abaixo para participar como convidado.
email-watcher-claim-link = Reivindicar esta marcação: { $url }
email-watcher-claim-footer = Também a pode reivindicar a partir do seu painel.
email-claim-confirmed-subject = Marcação reivindicada: { $event }, { $guest } ({ $date })
email-claim-confirmed-footer = Será adicionado como participante nesta reunião.
email-attendee-greeting = Olá,
email-attendee-message = Foi adicionado como participante numa marcação.
email-attendee-rescheduled-message = Uma marcação em que participa mudou para uma nova hora.
email-attendee-cancelled-message = Uma marcação em que participa foi cancelada.
email-attendee-cancelled-subject = Cancelada: { $event }
email-original-booking-cancelled = A sua marcação original também foi cancelada.
email-pick-new-time-subject = Reagendamento: { $event }, escolha uma nova hora
email-pick-new-time-message = { $host } precisa de reagendar a sua marcação. Escolha uma nova hora.
email-pick-new-time-link = Escolher uma nova hora: { $url }
email-rescheduled-message = A sua marcação foi reagendada por { $host }.
email-reschedule-approved-message = { $host } confirmou a nova hora da sua marcação.
email-rescheduled-ics-attached-plain = Segue em anexo um convite de calendário atualizado.
email-rescheduled-ics-attached-html = Segue em anexo a este e-mail um convite de calendário atualizado.
email-need-to-reschedule = Precisa de reagendar? { $url }
email-invite-subject = { $host } convidou-o a marcar: { $event }
email-invite-message = { $host } convidou-o a marcar: { $event }
email-invite-link = Clique no link abaixo para escolher uma hora:
email-invite-action = Escolher uma hora
email-cancel-reason-calendar-deleted = O anfitrião eliminou o evento da agenda.

# Embed snippet generator (templates/embed.html)
embed-page-title = Incorporar — { $title }
embed-heading = Incorporar: { $title }
embed-subtitle = Gere um excerto de código para incorporar este tipo de evento no seu próprio site.
embed-warn-internal = Atenção: este tipo de evento é <strong>interno</strong>. Os visitantes do site precisam de um link de convite válido para marcar, e o excerto gerado não inclui nenhum. Considere mudar a visibilidade para pública para o incorporar diretamente.
embed-warn-private = Atenção: este tipo de evento é <strong>privado</strong>. Os visitantes do site precisam de um link de convite válido para marcar, e o excerto gerado não inclui nenhum. Considere mudar a visibilidade para pública para o incorporar diretamente.
embed-warn-private-team = Atenção: esta equipa é <strong>privada</strong>. Os visitantes do site não conseguem marcar sem o link de convite da equipa, e o excerto gerado não o inclui. Considere tornar a equipa pública para a incorporar diretamente.
embed-need-username = Tem de definir um <strong>nome de utilizador</strong> antes de poder incorporar este tipo de evento; o link de incorporação é { $path }. { $link } e volte depois.
embed-need-username-link = Defina um nome de utilizador nas definições
embed-username-placeholder = utilizador
embed-tab-inline = Integrado
embed-tab-floating = Botão flutuante
embed-tab-element = Clique num elemento
embed-layout = Esquema
embed-theme = Tema
embed-theme-auto = Automático (segue o visitante)
embed-brand-color = Cor da marca
embed-use-org-color = Usar a cor da organização
embed-fix-time-format = Formato da hora fixo (oculta a escolha 12h/24h)
embed-fixed-tz = Mostrar as horas no fuso horário do evento (oculta o seletor de fuso horário)
embed-fixed-tz-hint = Ideal para marcações presenciais. Os visitantes veem a hora local do evento, com o fuso horário indicado.
embed-button-text = Texto do botão
embed-button-default = Marcar uma reunião
embed-button-position = Posição do botão
embed-pos-bottom-right = Canto inferior direito
embed-pos-bottom-left = Canto inferior esquerdo
embed-pos-top-right = Canto superior direito
embed-pos-top-left = Canto superior esquerdo
embed-button-colors = Cores do botão
embed-button-fg-placeholder = texto
embed-button-colors-hint = Fundo / texto
embed-show-icon = Mostrar o ícone de calendário
embed-element-help = Insira o excerto uma única vez no seu site e, depois, acrescente os atributos data indicados a qualquer elemento clicável (botão, link, div) que deva abrir a janela de marcação.
embed-snippet = Excerto de código
embed-loading = A carregar…
embed-preview = Pré-visualização em direto
embed-preview-back = voltar à pré-visualização
embed-preview-floating-hint = Clique no botão para simular a janela de marcação
embed-preview-element-hint = Elementos de demonstração: no seu site, acrescente os atributos data do excerto a qualquer elemento. Clique num deles para experimentar a janela:
embed-preview-text-link = ou clique neste link de texto
embed-snippet-attr-comment = Acrescente estes atributos a qualquer elemento clicável da sua página:

# Leftovers in partly translated pages (host reschedule, impersonation banner, slots, team settings)
host-resched-when = { $date }, das { $start } às { $end }
base-impersonating = Está a fazer-se passar por { $name }
slots-rescheduling-banner = A reagendar: { $title } (atualmente { $date } às { $time })
slots-invite-required-title = A marcação requer um link de convite
team-settings-slug-url = Usado no URL da equipa: { $url }
team-event-type-no-teams = Ainda não existem equipas.
team-event-type-not-team-admin = Não é administrador de nenhuma equipa.

# Google Calendar connection errors (src/web/sources.rs)
google-error-not-configured = A integração com o Google Calendar não está configurada. Peça ao seu administrador que configure as credenciais OAuth2 do Google no painel de administração.
google-error-no-base-url = O URL base público não está configurado. Defina-o com a variável de ambiente CALRS_BASE_URL ou no painel de administração, em Definições do sistema, antes de usar os fluxos OAuth2.
google-error-authorization = A autorização do Google falhou: { $error }
google-error-token-exchange = A troca do token falhou: { $error }
google-error-account-email = Não foi possível obter o e-mail da conta Google: { $error }

# Admin panel notices (src/web/admin.rs)
admin-resource-feed-invalid = URL do feed inválido: { $error }
admin-resource-feed-check-failed = A verificação do feed falhou: { $error }
admin-resource-caldav-invalid = URL CalDAV inválido: { $error }
admin-resource-credentials-failed = Não foi possível guardar as credenciais: { $error }
admin-resource-added = Recurso «{ $name }» adicionado. Eventos em cache: { $count }.
admin-resource-updated = Recurso atualizado. Eventos em cache: { $count }.
admin-resource-deleted = Recurso eliminado.
admin-resource-not-found = Recurso não encontrado.
admin-resource-synced = Feed sincronizado. Eventos em cache: { $count }.
admin-resource-sync-error = A sincronização falhou: { $error }
admin-resource-no-caldav-url = Não há nenhum URL CalDAV configurado, e não foi possível deduzir um a partir do URL do feed.
admin-resource-no-write-credentials = Não há credenciais de escrita disponíveis (não há conta de serviço, e nenhum membro que o tenha autorizado tem uma fonte de agenda correspondente).
admin-resource-write-passed = Teste de escrita bem-sucedido com { $user } (criação: { $created }, limpeza: { $cleaned }).
admin-resource-write-verified = verificado
admin-resource-write-unverified = não verificado
admin-resource-write-check-calendar = verifique a agenda do recurso
admin-resource-write-failed = O teste de escrita falhou. Último erro: { $error }
admin-base-url-invalid = O URL base tem de ser um URL http(s) absoluto, p. ex. https://cal.example.com
admin-company-link-invalid = O link da empresa tem de começar por http:// ou https://
admin-smtp-host-required = O servidor SMTP é obrigatório.
admin-smtp-from-invalid = Introduza um endereço de e-mail de remetente válido.
admin-smtp-port-invalid = A porta SMTP tem de ser um número entre 1 e 65535.
admin-smtp-tls-invalid = O modo TLS tem de ser «starttls», «tls» ou «none».
admin-smtp-password-required = É necessária uma palavra-passe para configurar o SMTP pela primeira vez.
admin-sms-switch-needs-secret = Para mudar de gateway de SMS, tem de introduzir a credencial desse gateway.
admin-sms-settings-invalid = Definições de SMS: { $error }.
admin-sms-sender-format = Um remetente de SMS numérico tem de estar no formato internacional, p. ex. +351912345678.
admin-sms-not-configured = O SMS não está configurado.
admin-sms-load-failed = Não foi possível carregar a configuração de SMS.
admin-sms-check-accepted = Credenciais aceites pelo gateway.
admin-sms-bad-number = Esse número de telefone não pode ser usado.
admin-sms-test-body = Mensagem de teste do Agendas.pt. O seu gateway de SMS funciona.
admin-sms-test-accepted = Mensagem de teste aceite pelo gateway.
admin-sms-test-over-cap = O limite diário de SMS foi atingido, por isso a mensagem de teste não foi enviada. As mensagens de teste contam para o limite diário como qualquer outra.
admin-sms-test-ledger-failed = Não foi possível registar o consumo de SMS, por isso a mensagem de teste não foi enviada.

## Local multi-factor authentication

mfa-title = Autenticação de dois fatores
mfa-invalid = A verificação falhou. Confirme a palavra-passe ou o código. Cada código só pode ser usado uma vez; se necessário, aguarde por um novo código. Após demasiadas tentativas, aguarde 15 minutos. Se a configuração expirou, recomece.
mfa-restart = Voltar ao início de sessão
mfa-manage = Gerir a autenticação de dois fatores
mfa-recovery-help = Guarde estes códigos de recuperação num local seguro. São mostrados apenas uma vez. Cada código substitui um código da aplicação de autenticação numa única utilização. Novos códigos de recuperação substituem todos os anteriores.
mfa-continue = Continuar para o painel
mfa-continue-consent = Continuar para a página de aprovação
mfa-enabled = A autenticação de dois fatores está ativada.
mfa-disabled = A autenticação de dois fatores está desativada.
mfa-required-help = O seu administrador exige autenticação de dois fatores para as contas locais. Não a pode desativar.
mfa-code = Código da aplicação de autenticação ou código de recuperação
mfa-regenerate = Gerar novos códigos de recuperação
mfa-disable = Desativar a autenticação de dois fatores
mfa-enable = Configurar a autenticação de dois fatores
mfa-changes-help = As alterações requerem a sua palavra-passe. Desativar a autenticação de dois fatores ou substituir os códigos de recuperação também requer um código e termina as suas outras sessões.
mfa-back = Voltar às definições
mfa-setup-help = Leia este código QR com a sua aplicação de autenticação, ou introduza manualmente a chave abaixo. Introduza um código de seis dígitos para concluir a configuração. A configuração expira ao fim de 10 minutos.
mfa-qr-alt = Código QR de configuração da aplicação de autenticação
mfa-login-help = Introduza um código da sua aplicação de autenticação, ou use um dos códigos de recuperação que guardou. Este início de sessão expira ao fim de 10 minutos.
mfa-totp-code = Código de seis dígitos da aplicação de autenticação
mfa-verify = Verificar
mfa-policy-help = Esta política aplica-se às contas locais. O SSO usa a MFA do fornecedor de identidade. Os administradores locais têm de configurar a MFA antes de alterar esta política. Exigir MFA termina as sessões locais que não passaram pela MFA e obriga a configurá-la no próximo início de sessão.
mfa-policy = Política de MFA para contas locais
mfa-optional = Opcional
mfa-required = Obrigatória
mfa-save-policy = Guardar a política de MFA

# First day of the week (#330)
week-start-label = Primeiro dia da semana
week-start-inherit-site = Usar a predefinição do site
week-start-inherit-owner = Usar a predefinição do proprietário

## Booking directory and personal favorites

directory-title = Diretório de reuniões
directory-help = Encontre o link de reunião de um colega ou de uma equipa. Marque com estrela as reuniões que partilha com frequência para as ter no seu painel.
directory-search = Pesquisar por pessoa, equipa ou título da reunião
directory-find = Pesquisar
directory-favorites-only = Só favoritos
directory-favorites = Reuniões favoritas
directory-browse = Explorar o diretório
directory-generate = Gerar link de convite
directory-invite-help = Convite de utilização única, válido durante 7 dias.
directory-add = Adicionar { $title } aos favoritos
directory-remove = Remover { $title } dos favoritos
directory-added = Adicionado aos favoritos.
directory-removed = Removido dos favoritos.
directory-error = Não foi possível concluir esta ação. Atualize a página e tente novamente.
directory-manual-copy = Copie este link manualmente:
directory-empty = Não foram encontradas reuniões. Tente outra pesquisa.
directory-favorites-empty = Não foram encontrados favoritos. Marque reuniões com estrela no diretório para as ver aqui.
directory-with-hosts = Com { $names }

microsoft-calendar-title = Agenda Microsoft 365 / Outlook.com
microsoft-calendar-help = Ligue a sua agenda Microsoft com consentimento delegado. A sua conta Microsoft pode ser diferente da conta com que inicia sessão no Agendas.pt. Para o Exchange no local, use o backend EWS abaixo.
microsoft-calendar-connect = Ligar uma agenda Microsoft
microsoft-calendar-unconfigured = Um administrador tem de configurar a aplicação Microsoft antes de ser possível ligar agendas.
microsoft-admin-help = Registe uma aplicação Web com este URI de redirecionamento exato. Peça as permissões delegadas Calendars.ReadWrite, User.Read e offline_access (não as permissões de aplicação). Cada utilizador liga a sua própria conta. Não são necessários fluxos implícitos nem de cliente público.
microsoft-tenant-label = Inquilino Microsoft
microsoft-tenant-help = common permite deliberadamente contas profissionais ou escolares e contas pessoais, se o registo da aplicação aceitar ambas. Use organizations só para contas profissionais ou escolares, consumers só para contas pessoais, ou um UUID de inquilino ou um domínio verificado para restringir o acesso.
microsoft-admin-save = Guardar as definições Microsoft
microsoft-error-impersonation = Não é possível ligar uma agenda Microsoft enquanto se faz passar por outro utilizador.
microsoft-error-start = Não foi possível iniciar a autorização Microsoft. Verifique a configuração da aplicação e o URL base público HTTPS, e confirme que esta fonte pertence à sua conta.
microsoft-error-state = O estado da autorização Microsoft é inválido, expirou ou já foi usado, ou a sua sessão mudou. Inicie novamente a ligação.
microsoft-error-consent = A autorização Microsoft não foi concluída. Recomece e autorize a leitura e escrita da agenda, o acesso ao perfil e o acesso offline.
microsoft-error-connect = Não foi possível ligar a agenda Microsoft. Verifique as definições e as permissões da aplicação. Para voltar a ligar, escolha a conta Microsoft original; para usar outra conta, adicione uma nova fonte.
microsoft-error-sync = A conta Microsoft foi ligada, mas a sincronização da agenda falhou. Confirme que a conta tem uma agenda Exchange Online ou Outlook.com. Volte às fontes de agenda para sincronizar novamente ou voltar a ligar.
microsoft-error-selection = A conta Microsoft foi ligada, mas não foi possível carregar a seleção de agendas. Volte às fontes de agenda.
microsoft-error-settings = As definições Microsoft não foram guardadas. Verifique o UUID do cliente, o inquilino e o acesso à base de dados. Um segredo em branco mantém o segredo existente.
microsoft-error-heading = Agenda Microsoft não ligada
microsoft-error-settings-heading = Definições Microsoft não guardadas
microsoft-error-back-admin = Voltar ao painel de administração
source-test-microsoft-ok = Ligação à agenda Microsoft OK.
source-test-microsoft-failed = A ligação à agenda Microsoft falhou. Verifique o acesso à agenda ou volte a ligá-la.
source-test-microsoft-credentials = Não foi possível carregar as credenciais da agenda Microsoft. Volte a ligar a sua conta.
microsoft-callback-needs-https = Defina como URL base público uma origem HTTPS, sem caminho, para ver o URL de retorno a registar.
source-form-backend-ews = Microsoft Exchange no local (EWS)

# Global Exchange (EWS) impersonation: admin card and managed sources
sources-admin-managed = Gerida pelo administrador
sources-admin-managed-title = Configurada pelo administrador
sources-locked-notice = O seu administrador gere o Exchange de forma centralizada. Não é possível adicionar outras fontes de agenda.
sources-locked-by-admin = O administrador desativou a adição de fontes de agenda pessoais. A sua agenda Exchange é gerida de forma centralizada.
sources-managed-no-edit = Esta fonte de agenda foi configurada pelo administrador e não pode ser editada.
sources-managed-no-remove = Esta fonte de agenda foi configurada pelo administrador e não pode ser removida.
sources-managed-global-disabled = Esta fonte é gerida pelo administrador, mas o Exchange global está desativado.
admin-ews-title = Exchange (EWS): representação global
admin-ews-help = Configure um único endpoint do Exchange Web Services e uma conta de serviço com a função RBAC <code>ApplicationImpersonation</code>. A agenda de cada utilizador é então lida por representação, sem que tenha de introduzir credenciais. PowerShell no Exchange: <code>New-ManagementRoleAssignment -Name CalrsImpersonation -Role ApplicationImpersonation -User svc-agendas@oseudominio</code>.
admin-ews-endpoint = Endpoint
admin-ews-managed-count = Fontes geridas:
admin-ews-enable = Ativar o Exchange global por representação
admin-ews-url = URL do endpoint EWS
admin-ews-username = Nome de utilizador da conta de serviço
admin-ews-password = Palavra-passe da conta de serviço
admin-ews-password-keep = (deixe em branco para manter a atual)
admin-ews-password-unchanged = (inalterada)
admin-ews-password-placeholder = palavra-passe da conta de serviço
admin-ews-domain = Domínio das caixas de correio
admin-ews-optional = (opcional)
admin-ews-domain-help = Preencha ambos quando os endereços que o Agendas.pt conhece (UPN do AD, e-mail OIDC) estão num domínio diferente das caixas de correio do Exchange. Só é reescrito um endereço que esteja exatamente no domínio dos utilizadores, e a parte local mantém-se: <code>alice@example.local</code> → <code>alice@example.com</code>. Os endereços de qualquer outro domínio são usados tal como estão. Deixe ambos em branco para representar o endereço Agendas.pt de cada utilizador tal como está.
admin-ews-auto = Configurar automaticamente para todos os utilizadores (atuais e futuros)
admin-ews-auto-help = Quando assinalado, cada utilizador ativo com um endereço de confiança recebe uma fonte Exchange gerida: contas criadas com calrs user create, contas SSO cujo e-mail foi verificado pelo fornecedor de identidade e endereços confirmados abaixo. Ao guardar aqui, o processo é executado de imediato.
admin-ews-lock = Impedir que os utilizadores comuns adicionem as suas próprias fontes de agenda
admin-ews-lock-help = Os administradores não ficam sujeitos a este bloqueio. As fontes já adicionadas pelos utilizadores mantêm-se até as eliminar.
admin-ews-disable-note = Enquanto a funcionalidade está desligada, as fontes geridas são mantidas, mas não são sincronizadas, e nenhuma marcação é escrita nelas. Ao voltar a ligá-la, são retomadas.
admin-ews-remove = Remover as fontes geridas e apagar a palavra-passe de serviço
admin-ews-remove-confirm = Eliminar todas as fontes Exchange geridas, com as agendas e os períodos ocupados que o Agendas.pt guardou em cache a partir delas, e a palavra-passe de serviço guardada? O Exchange global fica desligado. As marcações já escritas nas caixas de correio permanecem lá.
admin-ews-notice-removed = Fontes geridas removidas: { $count }. A palavra-passe de serviço foi apagada e o Exchange global está desligado. As marcações já escritas nas caixas de correio permanecem lá.
admin-ews-notice-https-required = O endpoint EWS tem de usar https://: a palavra-passe da conta de serviço é enviada em cada pedido. Nada foi guardado.
admin-ews-notice-password-cleared = Definições guardadas. O endpoint ou a conta de serviço mudou, por isso a palavra-passe guardada foi apagada: tem de a introduzir novamente para que o Exchange global funcione.
admin-ews-notice-source-removed = Fonte gerida removida, com as agendas e os períodos ocupados em cache.
admin-ews-row-remove = Remover
admin-ews-row-remove-confirm = Remover a fonte Exchange gerida de { $email }, com as agendas e os períodos ocupados em cache? A configuração automática volta a criá-la ao próximo guardar, confirmação ou início de sessão SSO; suspender a conta impede-o.
admin-ews-trust-no-mailbox = nenhuma (o endereço não corresponde a nenhuma caixa de correio)
admin-ews-notice-selections-reset = A caixa de correio lida por algumas fontes geridas mudou, por isso as respetivas agendas são descobertas de novo. Tipos de evento cuja seleção de agendas foi reposta: { $count } (listados no registo do servidor).
admin-ews-notice-reconfirm = A substituição de domínio associa agora alguns endereços confirmados a outra caixa de correio. Endereços a confirmar novamente: { $count } (veja a lista abaixo).
admin-ews-row-taken-over = Transferida de { $user } em { $when }
admin-ews-notice-trust-changed = Nada foi confirmado: o endereço desta conta, ou a caixa de correio a que dá acesso, mudou desde que a página foi aberta. Reveja novamente a lista.
sources-managed-user-untrusted = Esta fonte é gerida pelo administrador, mas o endereço da conta ainda não foi confirmado, por isso não é sincronizada.
sources-managed-user-suspended = Esta fonte é gerida pelo administrador, mas a conta está desativada, por isso não é sincronizada.
admin-ews-save = Guardar as definições EWS
admin-ews-save-provision = Guardar e configurar já todos os utilizadores
admin-ews-status-title = Estado da sincronização por utilizador
admin-ews-status-summary = { $ok } de { $total } caixas de correio geridas a sincronizar. Um utilizador sem caixa de correio Exchange (p. ex., uma conta de administrador local) mostra sempre um erro. É normal.
admin-ews-col-user = Utilizador
admin-ews-col-mailbox = Caixa de correio
admin-ews-col-last-sync = Última sincronização
admin-ews-col-status = Estado
admin-ews-row-disabled = desativada
admin-ews-row-synced = Sincronizada
admin-ews-row-never = Nunca sincronizada
admin-ews-row-no-mailbox = Sem caixa de correio Exchange
admin-ews-notice-saved = Definições do Exchange guardadas.
admin-ews-notice-provisioned = Definições do Exchange guardadas. Fontes geridas criadas: { $count }.
admin-ews-notice-invalid-url = O URL do endpoint EWS não é válido (só http(s), sem endereços privados fora da lista autorizada). Nada foi guardado.
admin-ews-notice-incomplete = Para ligar o Exchange global, preencha o URL do endpoint, a conta de serviço e a respetiva palavra-passe. Nada foi guardado.
admin-ews-notice-provision-failed = As definições foram guardadas, mas a criação das fontes geridas falhou. Consulte o registo do servidor.
admin-ews-registration-warning = O registo aberto está ativo. As contas criadas dessa forma nunca recebem uma fonte Exchange gerida, nem com «configurar já todos os utilizadores»: nada prova que o endereço lhes pertence. Para dar uma caixa de correio a uma delas, confirme o endereço abaixo, ou execute calrs user trust-email, quando souber que pertence a essa pessoa.
admin-ews-from-domain = Domínio dos utilizadores
admin-ews-notice-override-domains = A substituição do domínio das caixas de correio requer os dois domínios, cada um um domínio simples como example.com: o domínio com que os utilizadores iniciam sessão e o domínio das caixas de correio. Nada foi guardado.
admin-ews-notice-trusted = Endereço confirmado. Com o Exchange global ligado, a fonte gerida do utilizador é criada agora: consulte a tabela de estado.
admin-ews-row-suspended = Conta desativada: não sincroniza
admin-ews-row-untrusted = Endereço não confirmado: não sincroniza
admin-ews-row-conflict = Não configurada: a fonte de outro utilizador já lê esta caixa de correio
admin-ews-trust-title = Endereços a confirmar
admin-ews-trust-help = Estas contas ativas nos domínios de e-mail permitidos têm um endereço que ninguém confirmou (registo aberto, ou criadas antes de existir esta verificação), por isso não recebem uma fonte Exchange gerida. Confirme um endereço só quando souber que pertence a essa pessoa: ao confirmá-lo, o Agendas.pt passa a ler a agenda dessa caixa de correio em nome dela.
admin-ews-trust-confirm = Confirmar
admin-ews-search = Pesquisar por utilizador ou caixa de correio
admin-ews-no-match = Nenhuma caixa de correio gerida nem endereço a confirmar corresponde a esta pesquisa.
admin-ews-conflicts-more = Caixa de correio já usada por outro utilizador: a mostrar { $shown } de { $total }.
admin-ews-http-warning = O endpoint usa http://: a palavra-passe da conta de serviço é enviada sem encriptação. Prefira https://.
# Time off (templates/time_off.html, src/web/time_off.rs, troubleshoot view)

nav-time-off = Ausências
time-off-page-title = Ausências
time-off-heading = Ausências
time-off-subtitle = Períodos em que não aceita marcações. Todos os tipos de evento em que é anfitrião os respeitam, pessoais e de equipa. Os convidados só veem que essas horas não estão disponíveis.
time-off-upcoming = Previstas
time-off-empty = Não há ausências previstas.
time-off-kept-notice = As marcações já feitas dentro de um período são mantidas: adicionar uma ausência não cancela nada. Se precisar, cancele-as ou reagende-as em Marcações.
time-off-pending-notice = Os pedidos à espera da sua aprovação dentro de um período já não podem ser aprovados: recuse-os, ou elimine primeiro a ausência.
time-off-in-progress = A decorrer
time-off-entered-in = Introduzida em { $timezone }
time-off-delete = Eliminar
time-off-delete-confirm = Eliminar esta ausência? As horas voltam a ficar disponíveis para marcação.
time-off-add-heading = Adicionar ausência
time-off-from = De
time-off-to = Até
time-off-time-optional = Hora (opcional)
time-off-times-help = Deixe as horas em branco para bloquear dias inteiros, com as duas datas incluídas. As horas estão no seu fuso horário, { $timezone }.
time-off-label = Nota (opcional)
time-off-label-help = Só o próprio a vê, aqui e em Diagnóstico. Os convidados e os colegas de equipa nunca a veem.
time-off-team-admins-notice = Os administradores das suas equipas e os administradores da instância veem as datas e as horas das suas ausências, nunca a nota.
time-off-add-submit = Adicionar ausência
time-off-added = Ausência adicionada.
time-off-deleted = Ausência eliminada.
time-off-range = De { $start } a { $end }
time-off-at = { $date }, { $time }
time-off-same-day = { $date }, das { $start } às { $end }
time-off-from-time = { $date }, a partir das { $time }
time-off-until-time = { $date }, até às { $time }
time-off-impersonating = Está a ver esta página como { $name }. Aqui, as ausências são só de leitura e as notas estão ocultas.
time-off-error-date = Introduza as datas como AAAA-MM-DD e as horas como HH:MM.
time-off-error-order = O fim tem de ser posterior ao início.
time-off-error-too-long = Um período pode durar, no máximo, um ano.
time-off-error-past = Este período já terminou.
time-off-error-label = A nota pode ter, no máximo, 200 caracteres.
time-off-error-too-many = Já tem 100 períodos previstos. Elimine alguns antes de adicionar mais.
time-off-hint = Para bloquear datas em todos os tipos de evento de uma só vez, use { $link }.
troubleshoot-label-time-off = Ausência
troubleshoot-legend-time-off = Ausência

directory-all-favorites = Todos os favoritos
pager-label = Páginas
pager-range = { $from } a { $to } de { $total }
pager-previous = Anterior
pager-next = Seguinte
admin-users-search = Pesquisar
admin-figures-cached = Números das marcações calculados há { $seconds } s.

# OAuth connection consent (templates/auth/consent.html)
oauth-title = Ligar uma aplicação
oauth-intro = Permitir que esta aplicação aceda ao Agendas.pt como { $email }? O nome da aplicação é indicado pelo seu programador. Confirme o endereço de retorno antes de aprovar.
oauth-events = Consultar os tipos de evento a que tem acesso
oauth-blocks = Consultar os períodos ocupados da sua agenda
oauth-invites = Criar links de convite para marcações com as suas permissões
oauth-profile-read = Consultar o ID da sua conta, o seu endereço de e-mail, se esse endereço está verificado e o seu fuso horário
oauth-allow = Permitir acesso
oauth-deny = Recusar

# Connected apps (templates/dashboard_apps.html, admin user menu)

apps-page-title = Aplicações ligadas
apps-heading = Aplicações ligadas
apps-subtitle = Aplicações que autorizou a agir em seu nome, como assistentes de IA ligados por MCP. Revogar uma termina o acesso de imediato.
apps-approved = Aprovada em { $date }
apps-last-used = Última utilização em { $date }
apps-never-used = Ainda não utilizada
apps-revoke = Revogar
apps-revoke-confirm = Revogar o acesso de { $name }? A aplicação tem de ser aprovada novamente para voltar a ligar-se.
apps-revoked = Acesso revogado.
apps-empty = Não há nenhuma aplicação ligada. Um cliente MCP pede a sua aprovação da primeira vez que se liga.
oauth-slots = Consultar as horas disponíveis para marcação dos tipos de evento que gere
oauth-bookings-read = Consultar as marcações em que é anfitrião, com os dados dos convidados
oauth-bookings-write = Marcar, cancelar e reagendar nos tipos de evento que gere, com envio de e-mails aos convidados
oauth-api-closed = Esta aplicação pede para usar a API REST, que nesta instância só os administradores podem usar. Não pode ser aprovada.
api-tokens-page-title = Tokens de API
api-tokens-heading = Tokens de API
api-tokens-subtitle = Tokens que os seus próprios scripts usam para chamar a API REST do Agendas.pt em seu nome. Um token funciona até expirar ou até o revogar.
api-tokens-not-allowed = Nesta instância, só os administradores podem criar tokens de API.
api-tokens-new = Novo token
api-tokens-name = Nome
api-tokens-name-hint = Para que serve, por exemplo sincronização com o CRM
api-tokens-scopes = Permissões
api-tokens-expiry = Expira
api-tokens-expiry-7 = Daqui a 7 dias
api-tokens-expiry-30 = Daqui a 30 dias
api-tokens-expiry-90 = Daqui a 90 dias
api-tokens-expiry-365 = Daqui a um ano
api-tokens-expiry-never = Nunca
api-tokens-create = Criar token
api-tokens-created = Copie já este token: só é mostrado uma vez.
api-tokens-created-on = Criado em { $date }
api-tokens-expires-on = Expira em { $date }
api-tokens-never-expires = Nunca expira
api-tokens-revoke-confirm = Revogar { $name }? Os scripts que o usam deixam de funcionar de imediato.
api-tokens-revoked = Token revogado.
api-tokens-empty = Ainda não há tokens de API.
api-tokens-error-name = Dê ao token um nome com 100 caracteres no máximo.
api-tokens-error-scope = Escolha pelo menos uma permissão.
api-tokens-error-limit = Já tem 20 tokens. Revogue primeiro um deles.
api-tokens-docs = A utilização de um token está descrita no capítulo API REST da documentação do Agendas.pt.
api-docs-title = Referência da API
api-docs-subtitle = Todos os endpoints da API REST do Agendas.pt, descritos pela própria instância.
api-docs-closed = Nesta instância, só os administradores podem usar a API REST.
api-docs-try = Para experimentar um pedido, escolha Authorize e cole um token de acesso pessoal. Esta página nunca envia a sua sessão para a API.
api-docs-tokens = Tokens de API
api-docs-spec = Documento OpenAPI (JSON)
api-docs-guide = Guia da API REST
api-docs-noscript = A referência interativa precisa de JavaScript. O documento OpenAPI descreve a mesma API.
admin-api-tokens = Tokens de API
admin-api-tokens-allow-all = Permitir que todos os utilizadores usem a API REST
admin-api-tokens-allow-all-help = Desativado por predefinição: só os administradores podem criar tokens de acesso pessoal ou ligar aplicações à API REST por OAuth, porque ambos leem dados dos convidados. Desativar esta opção suspende os tokens e as aplicações de API dos outros utilizadores até voltar a ser ativada. Os clientes MCP não são afetados.
admin-revoke-apps = Revogar aplicações ligadas ({ $count })

# Write destination per event type (#47)
etf-write-destination = Escrever as marcações confirmadas em
etf-write-destination-default = Predefinição (definição da fonte)
etf-write-destination-help = Só para este tipo de evento. Por predefinição, as marcações são escritas na agenda de escrita de cada uma das suas fontes. Num tipo de evento de equipa, aplica-se apenas às marcações em que é anfitrião.
etf-write-destination-team = Cada membro escolhe onde são escritas as marcações em que é anfitrião, em { $link }.
sources-destinations-heading = Marcações por tipo de evento
sources-destinations-help = Escolha a agenda onde são escritas as marcações confirmadas de cada tipo de evento. Num tipo de evento de equipa, aplica-se às marcações em que é anfitrião; os outros membros escolhem as suas. As marcações já escritas mudam na próxima escrita: um reagendamento, uma aprovação, uma nova tentativa ou uma reivindicação.
sources-destinations-saved = Guardado. As novas marcações vão para as agendas escolhidas aqui.
write-destination-not-yours = Nada foi guardado: escolha uma das suas próprias agendas, para um tipo de evento em que é anfitrião.
write-destination-unavailable = { $name } (indisponível)
write-destination-refused = Esta agenda recusou a última marcação ({ $error }), que foi escrita conforme a definição da fonte. A próxima marcação volta a tentar.
# Booking webhooks (templates/webhooks.html, admin card, #168)
webhooks-title = Webhooks
webhooks-back = Voltar aos tipos de evento
webhooks-subtitle = O Agendas.pt envia uma mensagem JSON assinada para estes endereços quando uma marcação é feita, pedida, aprovada, recusada, expira, é cancelada ou muda de hora.
webhooks-not-allowed = Nesta instância, os webhooks estão reservados aos administradores.
webhooks-endpoints = Destinos
webhooks-empty = Ainda não há webhooks. Adicione um abaixo para que o Agendas.pt notifique outro sistema das suas marcações.
webhooks-scope = Enviar eventos de
webhooks-scope-personal = Todos os meus tipos de evento pessoais
webhooks-scope-event-type = Tipo de evento: { $title }
webhooks-scope-team-event-type = Tipo de evento: { $title } ({ $team })
webhooks-added-by = Adicionado por { $name }
webhooks-state-off = Desligado
webhooks-never-sent = Ainda nada enviado
webhooks-state-ok = Último envio bem-sucedido
webhooks-state-failing = O último envio falhou
webhooks-queued =
    { $count ->
        [one] 1 envio à espera de nova tentativa
       *[other] { $count } envios à espera de nova tentativa
    }
webhooks-gave-up =
    { $count ->
        [one] 1 envio abandonado após todas as tentativas
       *[other] { $count } envios abandonados após todas as tentativas
    }
webhooks-send-test = Enviar teste
webhooks-enable = Ligar
webhooks-disable = Desligar
webhooks-delete = Remover
webhooks-delete-confirm = Remover este webhook? Os envios ainda pendentes são descartados.
webhooks-edit = Editar
webhooks-url = URL
webhooks-url-hint = (https)
webhooks-secret = Segredo de assinatura
webhooks-secret-hint = (pelo menos { $min } caracteres; assina cada pedido e nunca volta a ser mostrado)
webhooks-save = Guardar
webhooks-add = Adicionar um webhook
webhooks-add-submit = Adicionar webhook
webhooks-privacy-note = Cada mensagem contém o nome, o e-mail, o telefone e as notas do convidado. Envie-a apenas para um sistema a que confie esses dados.
webhooks-notice-created = Webhook adicionado. Use «Enviar teste» para verificar se chega.
webhooks-notice-updated = Webhook guardado.
webhooks-notice-deleted = Webhook removido.
webhooks-notice-enabled = Webhook ligado.
webhooks-notice-disabled = Webhook desligado. Os envios ainda pendentes foram descartados.
webhooks-notice-test-ok = Teste entregue: o destino respondeu com um estado 2xx.
webhooks-error-url = Introduza um URL completo, como https://hooks.example.com/agendas.
webhooks-error-https = O URL tem de começar por https://. O http simples só funciona para um servidor da lista de servidores privados autorizados.
webhooks-error-credentials = Retire o nome de utilizador e a palavra-passe do URL: é o segredo de assinatura que autentica o Agendas.pt.
webhooks-error-secret = O segredo de assinatura tem de ter entre 16 e 256 caracteres.
webhooks-error-scope = Não pode adicionar um webhook a esse tipo de evento.
webhooks-error-limit = Este âmbito já tem o máximo de 10 webhooks.
webhooks-error-test = O teste não foi entregue. O motivo aparece junto ao webhook.
admin-webhooks = Webhooks de marcações
admin-webhooks-help =
    { $count ->
        [one] Há 1 webhook configurado nesta instância.
       *[other] Há { $count } webhooks configurados nesta instância.
    }
admin-webhooks-allow-all = Permitir que qualquer utilizador adicione webhooks
admin-webhooks-allow-all-help = Desativado por predefinição: um webhook envia nomes, e-mails e telefones de convidados para um endereço escolhido pelo utilizador, por isso só os administradores podem adicionar um. Desativar esta opção interrompe os webhooks adicionados por outros utilizadores.
admin-webhooks-manage = Gerir os seus webhooks
webhooks-events = Eventos
webhooks-events-all = Todos os eventos
webhooks-event-created = Marcada (confirmada)
webhooks-event-requested = Pedida (à espera de aprovação)
webhooks-event-confirmed = Aprovada
webhooks-event-declined = Recusada
webhooks-event-expired = Expirada sem resposta
webhooks-event-cancelled = Cancelada
webhooks-event-rescheduled = Reagendada
webhooks-error-events = Escolha pelo menos um evento.
webhooks-error-test-limit = Demasiados testes em pouco tempo. Aguarde alguns minutos e tente novamente.
webhooks-added-by-former = Adicionado por um antigo membro
webhooks-signature-help = Cada pedido é assinado: <code>X-Calrs-Signature: sha256=&lt;hex&gt;</code> é um HMAC-SHA256 do corpo em bruto, com o segredo de assinatura como chave. O conteúdo e as verificações que o recetor deve fazer estão descritos na página Webhooks da documentação do Agendas.pt.
webhooks-state-suspended = Suspenso: quem o adicionou já não pode gerir este tipo de evento. Assuma-o para o retomar.
webhooks-adopt = Assumir
webhooks-notice-adopted = Webhook assumido e retomado.
webhooks-event-claimed = Reivindicada por um observador
webhooks-error-address = Este endereço não pode ser usado: o Agendas.pt só envia para endereços públicos da Internet, a não ser que o servidor esteja na lista de servidores privados autorizados.
webhooks-adopt-help = Ao assumi-lo, passa a ser seu e é retomado. Confirme o endereço para onde envia e defina um novo segredo de assinatura: quem o adicionou pode conhecer o anterior. Os envios ainda pendentes são descartados.
webhooks-error-not-suspended = Só é possível assumir um webhook suspenso.
webhooks-error-new-secret = O URL aponta agora para outro servidor: introduza também um novo segredo de assinatura.
webhooks-url-masked-hint = (só quem o adicionou vê o URL completo: introduza-o novamente para guardar)

# Booking questions (#210): booking form, answers, event type editor

book-question-choose = Escolha uma opção
book-question-pick-one = Assinale pelo menos uma opção.
book-question-read-policy = Ler a política
book-question-new-tab = (abre num novo separador)
answer-yes = Sim
answer-no = Não
answer-agreed = Aceite
answer-not-agreed = Não aceite
answer-you-agreed = Aceitou
answer-you-did-not-agree = Não aceitou
answer-agreed-recorded-by = Aceite, registado por { $name }
answer-recorded-for-you-by = Registado em seu nome por { $name }
bookings-answers = Respostas
validate-notes-required = Acrescente uma nota para o anfitrião.
validate-question-required = Responda a «{ $question }».
validate-question-too-long = A resposta a «{ $question }» é demasiado longa.
validate-question-unknown-option = A resposta a «{ $question }» não é uma das opções disponíveis.
validate-questions-invalid = Não foi possível ler as perguntas da marcação. Recarregue a página e tente novamente.
validate-questions-too-many = Um tipo de evento pode fazer, no máximo, { $max } perguntas de marcação.
validate-question-kind = Pergunta { $position }: este tipo de pergunta não está disponível.
validate-question-kind-change = Pergunta { $position }: uma pergunta guardada mantém o seu tipo. Remova-a e adicione uma nova.
validate-question-label-empty = Pergunta { $position }: a pergunta está vazia.
validate-question-label-too-long = Pergunta { $position }: a pergunta é demasiado longa (200 caracteres, 1000 para uma caixa de verificação).
validate-question-help-too-long = Pergunta { $position }: o texto de ajuda é demasiado longo (500 caracteres no máximo).
validate-question-options-few = Pergunta { $position }: indique pelo menos duas opções.
validate-question-options-many = Pergunta { $position }: 30 opções no máximo.
validate-question-option-empty = Pergunta { $position }: uma das opções está vazia.
validate-question-option-too-long = Pergunta { $position }: uma das opções é demasiado longa (200 caracteres no máximo).
validate-question-option-duplicate = Pergunta { $position }: duas opções têm o mesmo texto.
validate-question-link = Pergunta { $position }: o link da política tem de ser um endereço completo que comece por https:// ou http://.
etf-section-booking-form = Formulário de marcação
etf-booking-form-help = Os convidados indicam sempre o nome e o e-mail. Acrescente as perguntas de que este tipo de evento precisa: os convidados respondem ao marcar, e as respostas chegam-lhe com a marcação.
etf-notes-mode = Campo de notas
etf-notes-mode-off = Oculto
etf-notes-mode-optional = Opcional
etf-notes-mode-required = Obrigatório
etf-q-empty = Ainda não há perguntas.
etf-q-add = Adicionar uma pergunta
etf-q-kind = Tipo
etf-q-kind-short-text = Texto curto
etf-q-kind-long-text = Texto longo
etf-q-kind-single-choice = Uma opção
etf-q-kind-multiple-choice = Várias opções
etf-q-kind-checkbox = Caixa de verificação
etf-q-label = Pergunta
etf-q-help = Texto de ajuda
etf-q-required = Obrigatória
etf-q-options = Opções
etf-q-option = Opção %1
etf-q-add-option = Adicionar uma opção
etf-q-remove-option = Remover esta opção
etf-q-consent = Esta caixa regista um consentimento (uma política de privacidade, uma gravação)
etf-q-link = Link da política
etf-q-link-help = Opcional. Aparece por baixo da caixa e abre num novo separador.
etf-q-in-calendar = Escrever a resposta no evento da agenda
etf-q-in-calendar-help = Desative para respostas sensíveis: quem consegue ler a sua agenda vê-las-ia.
etf-q-not-in-calendar = Fora do evento da agenda
etf-q-consent-word = Consentimento
etf-q-edit = Editar
etf-q-done = Concluído
etf-q-move-up = Mover para cima
etf-q-move-down = Mover para baixo
etf-q-remove = Remover
etf-q-untitled = Pergunta sem título
etf-q-kind-locked = Uma pergunta guardada mantém o seu tipo.
etf-q-limit = No máximo %1 perguntas.
etf-q-preview = Pré-visualizar a página de marcação
etf-q-key = Chave para webhooks: %1
etf-hint-questions-one = 1 pergunta
etf-hint-questions-other = %1 perguntas
etf-hint-no-questions = Sem perguntas

# Language names, for the languages a host speaks (landing.rs).
language-name-en = inglês
language-name-fr = francês
language-name-de = alemão
language-name-es = espanhol
language-name-it = italiano
language-name-pt = português
language-name-nl = neerlandês
language-name-pl = polaco
language-name-et = estónio
language-name-ar = árabe
language-name-zh = chinês
language-name-ja = japonês
language-name-ko = coreano
language-name-ru = russo
language-name-uk = ucraniano
language-name-sv = sueco
language-name-da = dinamarquês
language-name-nb = norueguês
language-name-fi = finlandês
language-name-cs = checo
language-name-ro = romeno
language-name-el = grego
language-name-tr = turco
language-name-hi = hindi
language-name-he = hebraico
language-name-hu = húngaro

# Sections and order of the landing pages (landing.rs, event type form, settings).
etf-section = Secção
etf-section-placeholder = Primeiros passos
etf-section-help = As reuniões com a mesma secção aparecem agrupadas por baixo dela na página pública, tal como foi escrita.
etf-section-order-link = Alterar a ordem
settings-based-in = Localização
settings-based-in-placeholder = Lisboa, Portugal
settings-based-in-help = Uma cidade ou região, mostrada por baixo do seu nome na sua página pública.
settings-speaks = Idiomas que fala
settings-speaks-help = Mostrados por baixo do seu nome na sua página pública, no idioma de cada visitante.
page-order-heading = Ordem da sua página
page-order-team-heading = Ordem da página de { $team }
page-order-subtitle = As secções e as reuniões aparecem na página pública por esta ordem. A secção de uma reunião é definida nas definições dela.
page-order-back = Voltar
page-order-empty = Ainda não há reuniões.
page-order-up = Mover para cima
page-order-down = Mover para baixo
page-order-section-up = Mover { $section } para cima
page-order-section-down = Mover { $section } para baixo
page-order-type-up = Mover { $title } para cima
page-order-type-down = Mover { $title } para baixo
page-order-not-listed = Fora da página pública (desativada, interna ou privada)

# Agendas.pt: keys of the fork's own features (footer, team switcher,
# content languages, Sooma calendar form). Kept apart from upstream's.
footer-powered-by = Com tecnologia de
footer-about = Sobre
team-switch-prefix = O assunto não é
team-switch-mid = ? Agende com a equipa
team-switch-or = ou
etf-lang-default = Idioma predefinido
etf-title-in-lang = Título em { $lang }
etf-lang-fallback-help = Os outros idiomas são mostrados aos visitantes que os leem. Deixe um campo em branco para usar o idioma predefinido.
etf-follow-default = Usar a minha { $link }: as alterações aplicam-se automaticamente a este tipo de evento.
etf-follow-default-link = disponibilidade predefinida
etf-follow-default-recommended = (recomendado)
settings-default-language = Idioma predefinido
settings-default-language-help = O idioma em que escreve os tipos de evento, a biografia e os textos das equipas. É também o idioma do painel e dos e-mails, e o que os visitantes leem quando o idioma deles não está disponível.
settings-active-languages = Idiomas adicionais
settings-active-languages-help = Assinale os idiomas em que quer também disponibilizar títulos, descrições e a biografia. O idioma predefinido está sempre ativo.
settings-active-languages-default = (predefinido)
settings-error-username-reserved = Este nome de utilizador está reservado. Escolha outro.
source-form-subtitle-sooma = Ligue o seu calendário Sooma para que a disponibilidade seja verificada quando os convidados fazem marcações. Introduza o nome de utilizador e a palavra-passe do calendário.
source-form-sooma-title = Calendário Sooma
