-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54507222, "Galaxy Worm", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 3 or lower \"Galaxy\" Effect Monster from your Deck, but it has its effects negated.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "galaxy" }, levelMax = 3, isEffect = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
