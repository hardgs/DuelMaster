-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(45383307, "Triamid Cruiser", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "gain 500 LP.", condition = function(g) return kit.check_cond(g, { t = "event", event = "summoned" }) end, operation = function(g) kit.op(g, { op = "heal", n = 500, who = "me" }) end }
  c:activate{ range = { "hand" }, description = "You can draw 1 card", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
  c:activate{ range = { "hand" }, description = "You can add 1 \"Triamid\" monster from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "triamid" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
