-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(81907872, "Ghostrick Specter", function(c)
  c:ignition{ range = { "monster" }, description = "You can change this card to face-down Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "changePos", sel = { t = "self" }, pos = "facedown" }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon this card from your hand in face-down Defense Position", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
