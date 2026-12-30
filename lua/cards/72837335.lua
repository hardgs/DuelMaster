-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(72837335, "Chronomaly Gordian Knot", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Chronomaly\" monster from your hand, and if you do, this card's Level becomes the current Level of that Special Summoned monster.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "chronomaly" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
