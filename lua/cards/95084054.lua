-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95084054, "Wattcannon", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "inflict 600 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 600, who = "opponent" }) end }
end)
