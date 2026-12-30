-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(9024198, "D/D/D Abyss King Gilgamesh", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"D/D\" monster from your Extra Deck or GY in Defense Position.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", pos = "defense", names = { "d/d" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
