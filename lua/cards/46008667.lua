-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46008667, "Noble Arms - Excaliburn", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It cannot be targeted by an opponent's card effects.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "cannot_be_targeted", dur = "end_turn" }) end }
end)
