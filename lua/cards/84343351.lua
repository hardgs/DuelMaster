-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84343351, "Crystal Clear Wing Over Synchro Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can negate the activation", operation = function(g) kit.op(g, { op = "negate", destroy = false }) kit.op(g, { op = "destroy", sel = { t = "target" } }) end }
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Clear Wing\" monster from your Extra Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "clear wing" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
