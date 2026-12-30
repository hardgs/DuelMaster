-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(48835607, "Galatea-I, the Orcust Automaton", function(c)
  c:ignition{ range = { "monster" }, description = "You can send 1 card from your hand to the GY;", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
  c:ignition{ range = { "grave" }, description = "Special Summon this card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
