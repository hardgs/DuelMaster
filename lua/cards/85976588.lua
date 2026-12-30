-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(85976588, "Elfnote Fortuna", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card (from your hand) to your center Main Monster Zone.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
