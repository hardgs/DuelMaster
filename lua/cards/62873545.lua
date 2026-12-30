-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62873545, "Dragon Master Knight", function(c)
  c:continuous{ stat = { atk = function(g, t) return 500 * kit.count_per(g, { text = "dragon monster you control, except this card" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "dragon monster you control, except this card" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 500 ATK for each Dragon monster you control, except this card." }
end)
