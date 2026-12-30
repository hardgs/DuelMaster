-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(29687169, "Arnis, the Empowered Warrior", function(c)
  c:ignition{ range = { "monster" }, description = "You can Special Summon 1 Spellcaster-Type monster with 1500 or less ATK from your Deck in Attack Position.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster", pos = "attack", race = "Spellcaster", atkMax = 1500 }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
