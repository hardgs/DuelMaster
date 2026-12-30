-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(27755794, "Radiant Typhoon Meghala", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Radiant Typhoon\" monster from your Deck with a different name than the monsters you control, also you cannot Special Summon for the rest of this turn, except WIND monsters.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", attribute = "WIND", names = { "radiant typhoon" }, exclude = "wind monsters" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
