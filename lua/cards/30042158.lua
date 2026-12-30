-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(30042158, "Cyber Ouroboros", function(c)
  c:ignition{ range = { "monster" }, description = "you can send 1 card from your hand to the Graveyard to draw 1 card.", operation = function(g) kit.op(g, { op = "discard", n = 1, who = "me" }) end }
end)
