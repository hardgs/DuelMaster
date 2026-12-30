-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(41916534, "Iron Hans", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 \"Iron Knight\" from your Deck, also if \"Golden Castle of Stromberg\" is not in a Field Zone when this effect resolves, you cannot Special Summon monsters from the Extra Deck for the rest of this turn.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "iron knight" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
