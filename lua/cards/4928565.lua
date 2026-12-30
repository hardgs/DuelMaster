-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(4928565, "Tearlaments Kashtira", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card from your hand", operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
  c:ignition{ range = { "monster" }, description = "You can send the top 2 cards of your Deck to the GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "mill", n = 2, who = "me" }) end }
end)
