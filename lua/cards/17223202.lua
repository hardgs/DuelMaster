-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17223202, "Amazoness Chain Master - Brink of Death Chain Dance", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon it to your field, ignoring its Summoning conditions, but neither player can activate its effects this turn.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
