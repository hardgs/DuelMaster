-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(8842266, "Poison of the Old Man", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Gain 1200 LP.", operation = function(g) kit.op(g, { op = "heal", n = 1200, who = "me" }) kit.op(g, { op = "damage", n = 800, who = "opponent" }) end }
end)
