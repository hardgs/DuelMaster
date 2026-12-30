-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23738096, "Supply Soldier of the Indestructible Insects", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand, then if you activated this effect in response to your opponent's effect activation", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "addProp", sel = { t = "target" }, prop = "negated_effects", dur = "end_turn" }) end }
end)
