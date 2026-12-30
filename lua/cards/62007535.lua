-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62007535, "Steelswarm Longhorn", function(c)
  c:ignition{ range = { "monster" }, description = "You can pay 1000 Life Points to target 1 monster on the field;", cost = function(g) if kit.pay(g, { op = "payLp", n = 1000 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
