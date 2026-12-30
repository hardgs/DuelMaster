-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5697558, "The Hidden City", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can add 1 \"Subterror\" monster from your Deck to your hand.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain" }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "subterror" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
  c:ignition{ range = { "monster" }, description = "you can negate the attack.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
