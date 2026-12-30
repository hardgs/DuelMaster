-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11961740, "Different Dimension Capsule", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "destroy this card and add the removed card to your hand.", operation = function(g) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
