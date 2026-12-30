-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89569453, "Banishing Trap Hole", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Banish that monster(s) with 1500 or less ATK, face-down.", operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" } }) end }
end)
