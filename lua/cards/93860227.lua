-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(93860227, "Necroquip Princess", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "Draw 1 card.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
