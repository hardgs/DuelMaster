-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(62893810, "Dicelops", function(c)
  c:ignition{ range = { "monster" }, description = "Look at your opponent's hand", operation = function(g) kit.op(g, { op = "revealHand", who = "opponent" }) kit.op(g, { op = "discard", n = 1, who = "me" }) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
