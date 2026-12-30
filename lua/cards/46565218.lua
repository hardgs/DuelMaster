-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46565218, "Santa Claws", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card (from your hand) to your opponent's field in Defense Position, by Tributing 1 monster they control.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can draw 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
