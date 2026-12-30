-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46159582, "Gishki Aquamirror", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "return that target to the hand.", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
