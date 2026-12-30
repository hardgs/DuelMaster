-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66976526, "Karakuri Steel Shogun mdl 00X \"Bureido\"", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Karakuri\" monster from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "karakuri" } }, n = { min = 1, max = 1 } }, pos = "attack" }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
