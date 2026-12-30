-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(81913510, "NEX", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 Level 4 monster with the same name from your Extra Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", level = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
