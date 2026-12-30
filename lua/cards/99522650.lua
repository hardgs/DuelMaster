-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(99522650, "Silent Magician, the Silent Fighter", function(c)
  c:ignition{ range = { "monster" }, description = "You can draw 1 card, or if your opponent drew by their own card effect, you draw the same number of cards instead.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
