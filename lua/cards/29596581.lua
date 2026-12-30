-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29596581, "Thunder Dragonroar", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Thunder Dragon\" monster from your Deck in Defense Position, but return it to the hand during the End Phase.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", pos = "defense", names = { "thunder dragon" } }, n = { min = 1, max = 1 } }, pos = "defense" }) end }
end)
