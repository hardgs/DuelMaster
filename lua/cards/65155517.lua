-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(65155517, "Speedroid Colonel Clackers", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Speedroid Colonel Clackers\" as a Tuner from your hand, Deck, or GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "speedroid colonel clackers" }, typeInc = "Tuner" }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
