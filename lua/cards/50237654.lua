-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50237654, "The Dark Magicians", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can draw 1 card, then if it was a Spell/Trap", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", kind = "spell" }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
