-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(46411259, "Metamorphosis", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Special Summon 1 Fusion Monster from your Extra Deck with the same Level as the Tributed monster.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "extra", filter = { where = "extra", who = "me", kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" }) end }
end)
