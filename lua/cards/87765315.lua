-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87765315, "Forge of the True Dracos", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "you can Special Summon 1 \"Dracoslayer\" or \"Dracoverlord\" monster from your Deck, ignoring its Summoning conditions.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", names = { "dracoslayer" } }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
