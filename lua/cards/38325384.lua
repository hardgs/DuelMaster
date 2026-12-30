-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(38325384, "Mythical Bestiary", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Send the top 2 cards of your Deck to the GY", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "mill", n = 2, who = "me" }) end }
  c:activate{ range = { "hand" }, description = "You can Special Summon 1 monster from your Deck that you can place a Spell Counter on", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
