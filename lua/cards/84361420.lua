-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84361420, "Edge Hammer", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Tribute 1 \"Elemental HERO Bladedge\" to target 1 monster your opponent controls;", cost = function(g) if kit.pay(g, { op = "tribute", n = 1, filter = { where = "field", who = "both", kind = "monster", names = { "elemental hero bladedge" } } }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
