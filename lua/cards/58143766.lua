-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(58143766, "Volcanic Emission", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Take 1 \"Volcanic\" monster from your Deck, and either add it to your hand or Special Summon it, ignoring its Summoning conditions, but return it to the hand during the End Phase.", operation = function(g) kit.op(g, { op = "add", sel = { t = "search", who = "both", where = "deck", filter = { where = "deck", who = "both", kind = "monster", names = { "volcanic" } }, n = { min = 1, max = 1 } }, reveal = true }) end }
end)
