-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20374520, "Begone, Knave!", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Return that monster to the hand.", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
