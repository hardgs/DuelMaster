-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(18738846, "Astrazma Urania", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card (from your hand) by returning 1 or 2 monsters you control to the hand.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can add this card to your hand.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
