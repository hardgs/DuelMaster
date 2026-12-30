-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(37021315, "Primineral Mandstrong", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "you can add 1 monster from your GY to your hand, except \"Primineral Mandstrong\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", names = { "primineral mandstrong" }, exclude = "gy" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
