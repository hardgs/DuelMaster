-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3113667, "Heavy Metal Raiders", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "You can Special Summon 1 DARK Machine monster from your hand.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Machine", attribute = "DARK" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
