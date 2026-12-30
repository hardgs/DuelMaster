-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27657173, "Red-Eyes Black Meteor Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "Special Summon this card from your hand, then increase its Level by 1.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
