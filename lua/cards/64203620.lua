-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64203620, "Jormungardr the Nordic Serpent", function(c)
  c:ignition{ range = { "monster" }, description = "Take 3000 damage.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "damage", n = 3000, who = "me" }) end }
end)
