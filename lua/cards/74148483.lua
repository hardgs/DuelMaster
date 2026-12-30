-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74148483, "Infernity Wildcat", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card (from your hand) by sending 1 other \"Infernity\" monster in your hand to the GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
