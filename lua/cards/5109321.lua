-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(5109321, "R.B. Stage Landing", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"R.B.\" monster from your Deck/Extra Deck with a different name than the cards you control.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "r.b." } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
