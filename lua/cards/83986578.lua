-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(83986578, "King Tiger Wanghu", function(c)
  c:ignition{ range = { "monster" }, description = "Destroy those monsters with 1400 or less ATK.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
end)
