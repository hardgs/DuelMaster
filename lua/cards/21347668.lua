-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(21347668, "Purrely Sleepy Memory", function(c)
  c:activate{ range = { "hand", "set" }, speed = 1, description = "Discard 1 card, and if you do, Special Summon 1 Level 1 \"Purrely\" monster from your Deck.", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
  c:activate{ range = { "hand" }, description = "You can draw 1 card.", operation = function(g) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
