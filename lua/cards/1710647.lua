-- Card logic in Lua. Compiled to JS by scripts/build-cards.js; shared helpers live in lua/lib/card-kit.lua.
card(1710647, "Yoa the Plague Ashtra", function(c)
  c:ignition{ range = { "hand" }, description = "You can Special Summon this card (from your hand) by revealing 1 face-down card you control and returning it to the hand or Extra Deck.", limit = { count = 1, per = "turn", scope = "name", group = "shared" }, operation = function(g) kit.op(g, { op = "summon", sel = { t = "self" }, pos = "attack" }) end }
end)
