-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(74615388, "Laevatein, Generaider Boss of Shadows", function(c)
  c:quick{ range = { "monster" }, speed = 2, description = "Special Summon 1 non-Fairy \"Generaider\" Xyz Monster from your Extra Deck", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", names = { "generaider" }, isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
