-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58477767, "Queen's Pawn", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon 1 Level 4 or lower \"Amazoness\" monster from your Deck.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "amazoness" }, levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
