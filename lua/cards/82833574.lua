-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(82833574, "Ars Magna Academic Arcane Apparition Acropolis", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon that monster from your Extra Deck, but it cannot be used as Link Material.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "target" }, pos = "attack" }) end }
end)
