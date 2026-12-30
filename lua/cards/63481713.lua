-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(63481713, "Siren Vortex of Atlantis", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 WATER monster from your hand.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", attribute = "WATER" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
