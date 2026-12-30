-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(38105306, "Life Shaver", function(c)
  c:activate{ description = "You can send this card to the GY, then make your opponent discard as many cards as possible, up to the number of counters that were on this card.", operation = function(g) kit.op(g, { op = "toGrave", sel = { t = "self" } }) end }
end)
