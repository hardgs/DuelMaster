-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3055837, "Trap of Board Eraser", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Negate the Effect Damage you receive and your opponent then selects 1 card from his/her hand and discards it.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
