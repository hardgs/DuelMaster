-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(28957126, "Evil Eye of Gorgoneio", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "add 1 \"Evil Eye\" Spell/Trap from your Deck to your hand, except \"Evil Eye of Gorgoneio\".", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "lpCompare", op = "<" }) end, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "evil eye" }, exclude = "deck" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
