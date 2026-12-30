-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46337945, "Aquamirror Meditation", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "return them to the hand.", operation = function(g) kit.op(g, { op = "toHand", sel = { t = "target" } }) end }
end)
