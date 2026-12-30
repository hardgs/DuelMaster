-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(402416, "Obliterate!!! Blaze", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can pay half your LP;", condition = function(g) return kit.check_cond(g, { t = "attack" }) end, cost = function(g) if kit.pay(g, { op = "payLpHalf" }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "addProp", sel = { t = "self" }, prop = "piercing", dur = "permanent" }) end }
end)
