-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58257569, "Red-Eyes Baby Dragon", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Level 7 or lower \"Red-Eyes\" monster from your Deck", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "red-eyes" }, levelMax = 7 }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 300, def = 0, dur = "permanent" }) end }
end)
