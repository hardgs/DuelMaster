-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(76403456, "Power Wall", function(c)
  c:activate{ range = { "set" }, speed = 2, description = "Send 1 card from the top of your Deck to the Graveyard for every 500 damage (round up) you are about to take, also you take no battle damage from that battle.", operation = function(g) kit.op(g, { op = "mill", n = 1, who = "me" }) end }
end)
