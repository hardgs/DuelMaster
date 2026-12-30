-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(17639150, "Saqlifice", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "It gains 300 ATK and cannot be destroyed by battle.", operation = function(g) kit.op(g, { op = "stat", sel = { t = "target" }, atk = 300, def = 0, dur = "permanent" }) end }
  c:activate{ range = { "hand" }, description = "You can add 1 \"Qli\" monster from your Deck to your hand.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "qli" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
