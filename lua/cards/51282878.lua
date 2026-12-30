-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(51282878, "Fishborg Planter", function(c)
  c:ignition{ range = { "monster" }, description = "You can send the top card of your Deck to the GY, then, if it is a WATER monster, Special Summon this card from the GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "mill", n = 1, who = "me" }) end }
end)
