-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(31053337, "Blackwing - Abrolhos the Megaquake", function(c)
  c:ignition{ range = { "monster" }, description = "Return that monster to the hand.", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
