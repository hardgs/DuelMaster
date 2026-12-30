-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(19403423, "Time-Tearing Morganite", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Draw 2 cards instead of 1 for your normal draw during your Draw Phase.", operation = function(g) kit.op(g, { op = "draw", n = 2, who = "me" }) end }
end)
