-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19636995, "Red Hared Hasty Horse", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon this card (from your hand) in Attack Position to your zone in that column.", condition = function(g) return kit.check_cond(g, { t = "control", who = "me", filter = { where = "field", who = "both", kind = "any" }, n = { min = 1, max = 1 } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "destroy", sel = { t = "self" } }) end }
end)
