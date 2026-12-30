-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(42868711, "Gora Turtle of Illusion", function(c)
  c:ignition{ range = { "monster" }, description = "Negate the effect of Spell and Trap Cards controlled by your opponent that target this face-up card on the field.", operation = function(g) kit.op(g, { op = "negate", destroy = false }) end }
end)
