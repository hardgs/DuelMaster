-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(81020646, "Void Ogre Dragon", function(c)
  c:quick{ range = { "monster" }, description = "You can negate the activation and destroy it.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
