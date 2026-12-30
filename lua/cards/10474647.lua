-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(10474647, "Depresspard", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "setStat", sel = { t = "self" }, key = "atk", value = 2500 }) kit.op(g, { op = "setStat", sel = { t = "self" }, key = "atk", value = 0 }) end }
end)
