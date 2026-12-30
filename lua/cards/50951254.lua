-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(50951254, "Magmacho Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "this card gains 400 ATK for each, until the end of this turn.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "self" }, atk = 400, def = 0, dur = "permanent" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card (but banish it when it leaves the field)", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
