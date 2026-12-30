-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62034800, "Infinitrack Anchor Drill", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 EARTH Machine monster from your hand in Defense Position, except \"Infinitrack Anchor Drill\".", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", pos = "defense", race = "Machine", attribute = "EARTH", names = { "infinitrack anchor drill" }, exclude = "infinitrack anchor drill" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
