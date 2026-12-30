-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3743515, "Steamed Sabersaurus", function(c)
  c:ignition{ range = { "monster" }, description = "You can detach 1 material from this card;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
