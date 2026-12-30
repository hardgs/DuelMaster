-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17550376, "Nemleria Dream Defender - Oreiller", function(c)
  c:continuous{ stat = { atk = function(g, t) return 500 * kit.count_per(g, { text = "monster your opponent currently controls, until the end of this turn" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "monster your opponent currently controls, until the end of this turn" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "this card gains 500 ATK for each monster your opponent currently controls, until the end of this turn." }
end)
