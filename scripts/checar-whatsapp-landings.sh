#!/usr/bin/env sh
# Guarda das landings publicadas (site-hair/ = www.hairacademiadabeleza.com.br).
# Decisão do Augusto em 04/12/2026 (substitui a de 18/10/2026):
#  - os botões de WhatsApp do site levam para o 5516991687977 (7977), a RARA
#    vendedora; o 8810 fica só no contato de privacidade/termos e no JSON-LD;
#  - risco aceito por ele: o 7977 é sessão não oficial (Baileys) e o site tem
#    Meta Pixel e Conversions API;
#  - 5516994612453 (2453, contato humano da RARA) e 5516996240005 também não
#    são destino de landing.
set -eu
DIR="${1:-site-hair}"
FALHOU=0
check() {
  if grep -rnIE --include='*.html' --include='*.js' --include='*.json' "$1" "$DIR" >/tmp/guarda.$$ 2>/dev/null; then
    echo "PROIBIDO ($2):"; cat /tmp/guarda.$$; FALHOU=1
  fi
}
check '994612453|99461[ .-]?2453|996240005|99624[ .-]?0005' 'numero que nao e destino de landing (so 8810)'
rm -f /tmp/guarda.$$
[ "$FALHOU" = 0 ] && echo "OK: landings sem numero desativado." || exit 1
