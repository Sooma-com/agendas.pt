#!/usr/bin/env python3
"""Agendas.pt: check that i18n/pt/main.ftl is complete and European Portuguese.

Fails (exit 1) when:
  - a key of i18n/en/main.ftl is missing from i18n/pt/main.ftl, or the
    Portuguese value uses other variables than the English one;
  - a Portuguese value still reads like Brazilian Portuguese (upstream's `pt`
    is pt-BR: você, usuário, tela, senha, arquivo, equipe, salvar, excluir,
    gerenciar, compartilhar, conectar, cadastro, a gerund after "estar"...).

Run from the repository root: python3 scripts/check-pt-pt.py
"""
import re
import sys

ID = re.compile(r"^(-?[a-zA-Z][a-zA-Z0-9_-]*)\s*=")


def parse(path):
    entries, cur, buf = {}, None, []
    for line in open(path, encoding="utf-8").read().split("\n"):
        m = ID.match(line)
        if m:
            if cur:
                entries[cur] = "\n".join(buf)
            cur, buf = m.group(1), [line.split("=", 1)[1]]
        elif cur and line[:1] in (" ", "\t", "}"):
            buf.append(line)
        else:
            if cur:
                entries[cur] = "\n".join(buf)
            cur, buf = None, []
    if cur:
        entries[cur] = "\n".join(buf)
    return entries


# Words that mark pt-BR (or a missed translation). Matched on whole words,
# case-insensitively, outside placeables and HTML tags.
BR_MARKERS = [
    r"você", r"vocês", r"usuári[oa]s?", r"tela", r"telas", r"senhas?", r"arquivos?",
    r"equipes?", r"salv(?:ar|e|o|a|as|os|ando)", r"exclu(?:ir|a|ído|ídos|ída|ídas|i)",
    r"gerenci(?:ar|e|ado|ada|ados|adas|a|amento)", r"compartilh\w*", r"conect(?:ar|e|ado|ada|ados|adas|a)",
    r"conexão", r"cadastr\w*", r"registrar", r"registrad[oa]s?", r"aplicativos?", r"contato",
    r"baix(?:ar|ado|adas|ados)", r"upload", r"time", r"ônibus", r"celular", r"padrão",
    r"\w+ando", r"\w+endo", r"\w+indo",
]
# Gerunds that are fine in pt-PT (nouns, adjectives or fixed expressions).
GERUND_OK = {"quando", "comando", "comandos", "segundo", "segundos", "mundo", "fundo",
             "lindo", "vindo", "bem-vindo", "bem-vinda", "fazendo", "sendo", "ainda",
             "ando", "endo", "indo", "brando", "nefando", "estupendo", "tremendo",
             "horrendo", "dividendo", "adendo", "remendo", "contando"}
PATTERN_KEYS = ("pattern", "jitsi")  # "padrão" is right there: a pattern, not a default
STRIP = re.compile(r"\{[^{}]*\}|<[^>]+>|`[^`]*`|https?://\S+")


def main():
    en = parse("i18n/en/main.ftl")
    pt = parse("i18n/pt/main.ftl")
    errors = []
    for key, value in en.items():
        if key not in pt:
            errors.append(f"{key}: missing in pt")
            continue
        if set(re.findall(r"\$\w+", value)) != set(re.findall(r"\$\w+", pt[key])):
            errors.append(f"{key}: variables differ from en")
    for key, value in pt.items():
        text = STRIP.sub(" ", value)
        for marker in BR_MARKERS:
            for m in re.finditer(rf"(?<![\w-]){marker}(?![\w-])", text, re.IGNORECASE):
                word = m.group(0).lower()
                if word in GERUND_OK:
                    continue
                if word == "padrão" and any(p in key for p in PATTERN_KEYS):
                    continue
                errors.append(f"{key}: pt-BR or untranslated word «{m.group(0)}»")
    if errors:
        print("\n".join(errors))
        print(f"\n{len(errors)} problem(s) in i18n/pt/main.ftl")
        return 1
    print(f"i18n/pt/main.ftl: {len(pt)} keys, complete and pt-PT")
    return 0


if __name__ == "__main__":
    sys.exit(main())
