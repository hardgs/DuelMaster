-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(70366448, "Drastic Draw", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Banish all monsters you control (min. 2);", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "monster", filter = { where = "field", who = "me", kind = "monster" }, n = { min = 1, max = 99, all = true } } }) kit.op(g, { op = "draw", n = 3, who = "me" }) end }
end)
