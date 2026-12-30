-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95626382, "DoomZ XII End - Drastrius", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "You can detach 1 material from this card;", condition = function(g) return kit.check_cond(g, { t = "chain", who = "opponent", kind = "monster" }) end, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
end)
