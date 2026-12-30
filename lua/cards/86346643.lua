-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(86346643, "Rainbow Neos", function(c)
  c:ignition{ range = { "monster" }, description = "Send 1 card from the top of your Deck to the Graveyard;", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "mill", n = 1, who = "me" }) end }
end)
