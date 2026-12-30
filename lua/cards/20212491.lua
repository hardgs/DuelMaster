-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(20212491, "Stray Purrely Street", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 Level 1 \"Purrely\" monster from your Deck or GY.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "purrely" }, level = 1 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
