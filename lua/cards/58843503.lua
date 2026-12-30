-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58843503, "Medium Piece Golem", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 \"Small Piece Golem\" from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "small piece golem" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
