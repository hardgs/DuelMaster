-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63612442, "X-Saber Souza", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute 1 \"X-Saber\" monster, then choose 1 of these effects;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", names = { "x-saber" } } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
