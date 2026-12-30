-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61441708, "Sacred Phoenix of Nephthys", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from the GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
