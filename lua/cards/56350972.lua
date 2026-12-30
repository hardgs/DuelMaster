-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(56350972, "Saffira, Queen of Dragons", function(c)
  c:ignition{ range = { "monster" }, description = "Draw 2 cards", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) kit.op(g, { op = "discard", n = 1, who = "me" }) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", attribute = "LIGHT", exclude = "graveyard" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
