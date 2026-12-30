-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(12931061, "U.A. Hyper Stadium", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can add 1 \"U.A.\" or \"F.A.\" monster from your Deck to your hand, OR add 1 \"U.A. Stadium\" from your GY to your hand.", condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "u.a." }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
