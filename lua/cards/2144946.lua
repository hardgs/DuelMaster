-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2144946, "F.A. Off-Road Grand Prix", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can add 1 \"F.A.\" card from your Deck to your hand, except \"F.A. Off-Road Grand Prix\".", condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "event", event = "destroyed" }, { t = "event", event = { "destroyed" } } } }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "f.a." }, exclude = "f.a. off-road grand prix" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
