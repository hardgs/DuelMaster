-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(263926, "Bonze Alone", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card (from your hand) in Attack Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
