-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85839825, "Xyz Energy", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Detach 1 Xyz Material you control to target 1 face-up monster your opponent controls;", cost = function(g) if kit.pay(g, { op = "detach", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
