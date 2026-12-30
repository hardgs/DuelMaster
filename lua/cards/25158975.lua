-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25158975, "Destiny HERO - Destro-Dogma", function(c)
  c:ignition{ range = { "monster" }, description = "inflict 2000 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 2000, who = "opponent" }) end }
end)
