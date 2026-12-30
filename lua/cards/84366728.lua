-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(84366728, "Vanguard of the Underground Emperor", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card, but place it on the bottom of the Deck when it leaves the field.", limit = { count = 1, per = "turn", scope = "name" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
