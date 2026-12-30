-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(57782164, "Gagagawind", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Gagaga\" monster from your hand as a Level 4 monster.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "gagaga" }, level = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
