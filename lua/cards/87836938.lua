-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(87836938, "Vylon Vanguard", function(c)
  c:ignition{ range = { "monster" }, description = "You can draw 1 card for each Equip Card that was equipped to this card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
