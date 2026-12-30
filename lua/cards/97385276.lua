-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(97385276, "Level Warrior", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon this card (from your hand) as a Level 4 monster.", condition = function(g) return kit.check_cond(g, { t = "and", c = { { t = "control", who = "me", filter = { where = "field", who = "both", kind = "monster" }, n = { min = 0, max = 0 } }, { t = "control", who = "opponent", filter = { where = "field", who = "me", kind = "monster" }, n = { min = 1, max = 1 } } } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
