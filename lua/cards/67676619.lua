-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(67676619, "Assault Lion", function(c)
  c:ignition{ range = { "monster" }, description = "You can add this card to your hand, then immediately after this effect resolves", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
