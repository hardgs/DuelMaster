-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(525110, "Cherry Inmato", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon up to 2 \"Inmato\" monsters from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "inmato" } }, n = { min = 0, max = 2 } }, pos = "attack" }) end }
end)
