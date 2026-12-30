-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(91646304, "Crusadia Arboria", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card (from your hand) in Defense Position to your zone a Link Monster points to.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
