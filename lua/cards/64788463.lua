-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(64788463, "King's Knight", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Jack's Knight\" from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "jack's knight" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
