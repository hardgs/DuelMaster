-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41763141, "Fata Dragna", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Fusion Monster from your Extra Deck in Defense Position (but negate its effects", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", pos = "defense", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "toExtra", sel = { t = "target" } }) end }
end)
