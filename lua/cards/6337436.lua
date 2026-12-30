-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6337436, "Rapid-Fire Magician", function(c)
  c:ignition{ range = { "monster" }, description = "Inflict 400 damage to your opponent each time you activate a Normal Spell Card.", operation = function(g) kit.op(g, { op = "damage", n = 400, who = "opponent" }) end }
end)
