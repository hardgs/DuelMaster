-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(3395226, "Mozarta the Melodious Maestra", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 LIGHT Fairy-Type monster from your hand.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", race = "Fairy", attribute = "LIGHT" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
