-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(96677818, "Spellbook Organization", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "return them to the top of the Deck in any order.", operation = function(g) kit.op(g, { op = "toDeck", sel = { t = "target" }, pos = "top" }) end }
end)
