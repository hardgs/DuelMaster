-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1061200, "F.A. City Grand Prix", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can add 1 \"F.A.\" card from your Deck to your hand, except \"F.A. City Grand Prix\".", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "event", event = { "destroyed" } }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "f.a." }, exclude = "f.a. city grand prix" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
