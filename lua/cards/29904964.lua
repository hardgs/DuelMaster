-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29904964, "Arisen Gaia the Fierce Knight", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Black Luster Soldier\" monster from your hand or Graveyard.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "black luster soldier" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
