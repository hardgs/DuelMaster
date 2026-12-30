-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59023523, "Cybernetic Magician", function(c)
  c:ignition{ range = { "monster" }, description = "You can discard 1 card to target 1 face-up monster on the field;", cost = function(g) if kit.pay(g, { op = "discard", n = 1 }) == false then return false end return true end, operation = function(g) kit.op(g, { op = "setStat", sel = { t = "target" }, key = "atk", value = 2000 }) end }
end)
