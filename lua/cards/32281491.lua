-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(32281491, "ZS - Ouroboros Sage", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 non-LIGHT \"Number\" monster from your GY, but negate its effects", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", attribute = "LIGHT", names = { "number" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
