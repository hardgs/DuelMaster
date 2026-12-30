-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(39838559, "F.A. Circuit Grand Prix", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can draw 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
  c:activate{ range = { "hand" }, description = "You can add 1 \"F.A.\" card from your Deck to your hand, except \"F.A. Circuit Grand Prix\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "f.a." }, exclude = "f.a. circuit grand prix" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
