-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(66712593, "Element Soldier", function(c)
  c:ignition{ range = { "monster" }, description = "Negate the effect of an Effect Monster that this card destroyed by battle.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
