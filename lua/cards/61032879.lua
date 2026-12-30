-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(61032879, "Synchronized Realm", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "inflict 500 damage to your opponent.", operation = function(g) kit.op(g, { op = "damage", n = 500, who = "opponent" }) end }
end)
