-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(59019082, "Garoth, Lightsworn Warrior", function(c)
  c:ignition{ range = { "monster" }, description = "Send the top 2 cards of your Deck to the GY", operation = function(g) kit.op(g, { op = "mill", n = 2, who = "me" }) kit.op(g, { op = "draw", n = 1, who = "me" }) end }
end)
