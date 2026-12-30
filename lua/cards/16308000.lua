-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(16308000, "Solemn Authority", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "it cannot be targeted by other card effects while this card is on the field.", operation = function(g) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "cannot_be_targeted", dur = "end_turn" }) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
