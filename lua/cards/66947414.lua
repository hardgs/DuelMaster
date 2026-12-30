-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66947414, "Boss Rush", function(c)
  c:activate{ range = { "hand" }, description = "you can Special Summon 1 \"B.E.S.\" monster or 1 \"Big Core\" from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "b.e.s." } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
