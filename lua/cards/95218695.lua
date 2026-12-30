-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(95218695, "Subterror Behemoth Dragossuary", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand in Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "defense" }) end }
  c:ignition{ range = { "monster" }, description = "You can change this card to face-down Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "self" }, pos = "facedown" }) end }
end)
