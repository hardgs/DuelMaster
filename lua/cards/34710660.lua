-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(34710660, "Electromagnetic Turtle", function(c)
  c:quick{ range = { "monster" }, description = "You can banish this card from your GY;", limit = { count = 1, per = "duel", scope = "name" }, condition = function(g) return kit.check_cond(g, { t = "phase", phase = "battle", who = "opponent" }) and kit.check_cond(g, { t = "phase", phase = "battle", who = "opponent" }) end, cost = function(g) if kit.pay(g, { op = "banishSelf", from = "grave" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "negateAttack" }) end }
end)
