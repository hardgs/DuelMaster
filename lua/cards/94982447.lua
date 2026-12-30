-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(94982447, "Dreiath III, the True Dracocavalry General", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"True Draco\" or \"True King\" monster from your Deck in Defense Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", pos = "defense", names = { "true draco" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
