-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(90557975, "Updraft", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Inflict 300 damage to your opponent for each Fog Counter you removed.", operation = function(g) kit.op(g, { op = "damage", n = 300, who = "opponent" }) end }
end)
