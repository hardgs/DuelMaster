-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1833916, "Heroic Challenger - Thousand Blades", function(c)
  c:ignition{ range = { "monster" }, description = "and if you do, change this card to Defense Position.", operation = function(g) kit.op(g, { op = "changePos", sel = { t = "self" }, pos = "defense" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card in Attack Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
