-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58346901, "Infernoble Knight Oliver", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand as a Level 1 monster.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
