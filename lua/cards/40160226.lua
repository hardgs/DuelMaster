-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(40160226, "Mecha Sea Dragon Plesion", function(c)
  c:ignition{ range = { "monster" }, description = "You can Tribute 1 WATER monster to target 1 face-up card your opponent controls;", limit = { count = 1, per = "turn", scope = "name" }, cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", attribute = "WATER" } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
