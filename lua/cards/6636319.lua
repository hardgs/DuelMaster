-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(6636319, "Evil\u{2605}Twin Ki-sikil Deal", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "draw 1 card when that card/effect resolves.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
