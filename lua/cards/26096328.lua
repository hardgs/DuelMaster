-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(26096328, "Superdreadnought Rail Cannon Juggernaut Liebe", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 material from this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 2000, def = 2000, dur = "permanent" }) end }
end)
