-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9742784, "Jet Synchron", function(c)
  c:ignition{ range = { "monster" }, description = "You can add 1 \"Junk\" monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "junk" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "grave" }, description = "You can send 1 card from your hand to the GY;", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
