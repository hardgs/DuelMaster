-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(25904894, "Karakuri Super Shogun mdl 00N \"Bureibu\"", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Karakuri\" monster from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "karakuri" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "banish it.", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = { where = "field", who = "opponent", kind = "any" } }) end, operation = function(g) kit.op(g, { op = "banish", sel = { t = "target" }, faceDown = false }) end }
end)
