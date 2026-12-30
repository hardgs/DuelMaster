-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76066541, "Dragon Dowser", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 EARTH Pendulum Monster from your Deck in Defense Position, but destroy it during the End Phase.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", pos = "defense", attribute = "EARTH", typeInc = "Pendulum" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
