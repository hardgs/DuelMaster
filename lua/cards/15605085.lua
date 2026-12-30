-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(15605085, "Genex Solar", function(c)
  c:ignition{ range = { "hand" }, description = "You can Normal Summon this card by Tributing 1 \"Genex\" monster.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
