-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(11012887, "Jurrac Guaiba", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Jurrac\" monster with 1700 or less ATK from your Deck, but it cannot declare an attack this turn.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "jurrac" }, atkMax = 1700 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
