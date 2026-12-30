-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(54562327, "Stake your Soul!", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 \"Vanquish Soul\" monster with the same Attribute, but a different name, from your Deck, but return it to the hand during the End Phase.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "vanquish soul" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
