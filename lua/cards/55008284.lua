-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(55008284, "The League of Uniform Nomenclature", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Special Summon as many cards as possible from your Deck with the same name as the selected monster.", operation = function(g) kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { where = "deck", who = "me", kind = "monster" }, n = { min = 1, max = 99 } }, pos = "attack" }) end }
end)
