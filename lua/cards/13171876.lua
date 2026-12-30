-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(13171876, "Laundry Dragonmaid", function(c)
  c:ignition{ range = { "monster" }, description = "You can send the top 3 cards of your Deck to the GY.", operation = function(g) kit.op(g, { op = "mill", n = 3, who = "me" }) end }
  c:ignition{ range = { "monster" }, description = "You can return this card to the hand, and if you do, Special Summon 1 Level 7 \"Dragonmaid\" monster from your hand or GY.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "toHand", sel = { t = "self" } }) end }
end)
