-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(2122975, "Trap Reclamation", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Discard 1 card and chain this card to a Trap Card you activated.", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
