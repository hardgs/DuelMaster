-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(14088859, "Neos Fusion", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 Fusion Monster from your Extra Deck that lists exactly 2 monsters as material, including \"Elemental HERO Neos\", by sending those monsters from your hand, Deck, or field, ignoring its Summoning conditions.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { where = "hand", who = "me", kind = "monster", names = { "elemental hero neos" }, isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
