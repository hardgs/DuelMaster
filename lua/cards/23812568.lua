-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(23812568, "Additional Mirror Level 7", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 2 monsters with the same name as that target from your Deck", target = function(g) return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { where = "field", who = "both", kind = "monster" } }) end, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" }) end }
end)
