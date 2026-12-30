-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(22754505, "Small Piece Golem", function(c)
  c:ignition{ range = { "monster" }, description = "you can Special Summon 1 \"Medium Piece Golem\" from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "medium piece golem" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
