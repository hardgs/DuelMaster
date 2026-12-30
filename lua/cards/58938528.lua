-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58938528, "Performapal Ladyange", function(c)
  c:ignition{ range = { "monster" }, description = "draw 2 cards.", operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
  c:ignition{ range = { "grave" }, description = "You can place this card in your Pendulum Zone.", limit = { count = 1, per = "turn", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "selfLocation", where = "grave" }) end, operation = function(g) kit.op(g, { op = "pendulumSet", sel = { t = "self" } }) end }
end)
