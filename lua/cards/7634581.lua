-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7634581, "Orichalcos Shunoros", function(c)
  c:ignition{ range = { "hand" }, description = "you can Special Summon this card from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:continuous{ stat = { atk = function(g, t) return 1000 * kit.count_per(g, { text = "monster your opponent controls" }) end, def = function(g, t) return 0 * kit.count_per(g, { text = "monster your opponent controls" }) end }, appliesTo = function(g, t) return kit.applies(g, t, { sel = { t = "self" } }) end, description = "This card gains 1000 ATK for each monster your opponent controls." }
end)
