-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(269012, "Mound of the Bound Creator", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can add 1 DIVINE monster from your Deck to your hand.", condition = function(g) return kit.check_cond(g, { t = "event", event = { "destroyed" } }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "DIVINE", exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
