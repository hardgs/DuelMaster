-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(89875646, "Triple Borrel Launch", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "you can Special Summon 1 \"Rokket\" monster with a different name from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "rokket" } }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { where = "grave", who = "me", kind = "monster", exclude = "gy" }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
