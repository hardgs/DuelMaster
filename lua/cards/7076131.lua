-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(7076131, "Next to be Lost", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Send 1 card from your Deck to the Graveyard with the same name as the selected card.", operation = function(g) kit.op(g, { op = "mill", n = 1, who = "me" }) end }
end)
