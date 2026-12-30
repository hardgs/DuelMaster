-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23784496, "Abyss Script - Opening Ceremony", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Gain 500 LP for each \"Abyss Actor\" monster you control.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
end)
